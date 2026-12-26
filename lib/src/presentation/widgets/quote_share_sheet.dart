import 'dart:io';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../l10n/l10n.dart';
import '../../core/constants/asset_constants.dart';
import '../layout/adaptive_sheet.dart';
import '../theme/app_colors.dart';
import 'app_chrome.dart';

/// Opens the "Share" sheet: the quote drawn on a card the reader can restyle
/// (tap the card), edit, then share or save as a PNG.
Future<void> showQuoteShareSheet(
  BuildContext context, {
  required String text,
  String? bookTitle,
  String? author,
}) {
  return showAdaptiveSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.sheetSurface,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => QuoteShareSheet(text: text, bookTitle: bookTitle, author: author),
  );
}

/// One look for the card. These are part of the exported image, so they
/// don't follow the app's light/dark theme.
class _CardStyle {
  final Color background;
  final Gradient? gradient;
  final Color text;
  final Color caption;
  final TextStyle Function(TextStyle) font;

  const _CardStyle({
    required this.background,
    this.gradient,
    required this.text,
    required this.caption,
    required this.font,
  });
}

final List<_CardStyle> _styles = [
  // Night: the design's default.
  _CardStyle(
    background: const Color(0xFF1C1C1B),
    text: Colors.white,
    caption: Colors.white.withValues(alpha: 0.35),
    font: (s) => GoogleFonts.amethysta(textStyle: s),
  ),
  // Paper.
  _CardStyle(
    background: const Color(0xFFF7F1E5),
    text: const Color(0xFF3A2E2B),
    caption: const Color(0xFF3A2E2B).withValues(alpha: 0.55),
    font: (s) => GoogleFonts.literata(textStyle: s),
  ),
  // Lime.
  _CardStyle(
    background: const Color(0xFFC6EF6F),
    text: const Color(0xFF15171C),
    caption: const Color(0xFF15171C).withValues(alpha: 0.55),
    font: (s) => GoogleFonts.sora(textStyle: s.copyWith(fontWeight: FontWeight.w500, fontSize: (s.fontSize ?? 19) - 1)),
  ),
  // Ink on white.
  _CardStyle(
    background: Colors.white,
    text: const Color(0xFF111111),
    caption: const Color(0xFF111111).withValues(alpha: 0.45),
    font: (s) => GoogleFonts.ebGaramond(textStyle: s.copyWith(fontStyle: FontStyle.italic, fontSize: (s.fontSize ?? 19) + 2)),
  ),
  // Dusk.
  _CardStyle(
    background: const Color(0xFF2B2F5C),
    gradient: const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF2B2F5C), Color(0xFF6A4C93)],
    ),
    text: Colors.white,
    caption: Colors.white.withValues(alpha: 0.5),
    font: (s) => GoogleFonts.playfairDisplay(textStyle: s),
  ),
  // Forest.
  _CardStyle(
    background: const Color(0xFF1F3B2D),
    text: const Color(0xFFF1EBDD),
    caption: const Color(0xFFF1EBDD).withValues(alpha: 0.5),
    font: (s) => GoogleFonts.lora(textStyle: s),
  ),
  // Rose.
  _CardStyle(
    background: const Color(0xFFF4DCD6),
    text: const Color(0xFF5A1F2B),
    caption: const Color(0xFF5A1F2B).withValues(alpha: 0.55),
    font: (s) => GoogleFonts.cormorantGaramond(
      textStyle: s.copyWith(fontWeight: FontWeight.w600, fontSize: (s.fontSize ?? 19) + 3),
    ),
  ),
  // Ocean.
  _CardStyle(
    background: const Color(0xFF0F3D4C),
    gradient: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF16606E), Color(0xFF0B2233)],
    ),
    text: Colors.white,
    caption: Colors.white.withValues(alpha: 0.5),
    font: (s) => GoogleFonts.merriweather(textStyle: s.copyWith(fontSize: (s.fontSize ?? 19) - 2)),
  ),
];

class QuoteShareSheet extends StatefulWidget {
  final String text;
  final String? bookTitle;
  final String? author;

  const QuoteShareSheet({super.key, required this.text, this.bookTitle, this.author});

  @override
  State<QuoteShareSheet> createState() => _QuoteShareSheetState();
}

class _QuoteShareSheetState extends State<QuoteShareSheet> {
  final _cardKey = GlobalKey();
  late final _textController = TextEditingController(text: widget.text.trim());

  int _style = 0;
  bool _editing = false;
  bool _showTitle = true;
  bool _showAuthor = false;
  TextAlign _align = TextAlign.start;
  bool _busy = false;
  bool _saved = false;

  bool get _hasTitle => (widget.bookTitle ?? '').trim().isNotEmpty;
  bool get _hasAuthor => (widget.author ?? '').trim().isNotEmpty;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  String get _caption {
    final parts = [
      if (_showTitle && _hasTitle) widget.bookTitle!.trim(),
      if (_showAuthor && _hasAuthor) widget.author!.trim(),
    ];
    return parts.join(' · ');
  }

  /// Renders the card to PNG bytes at 3x for a crisp image.
  Future<Uint8List?> _capture() async {
    try {
      await GoogleFonts.pendingFonts();
      await WidgetsBinding.instance.endOfFrame;
      final boundary = _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return null;
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      return data?.buffer.asUint8List();
    } catch (e) {
      debugPrint('Quote image failed: $e');
      return null;
    }
  }

  String get _fileName => 'quote_${DateTime.now().millisecondsSinceEpoch}.png';

  void _failed() {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.quoteImageFailed)));
  }

  Future<void> _share() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final bytes = await _capture();
      if (bytes == null) return _failed();
      final dir = await getTemporaryDirectory();
      final file = File(p.join(dir.path, _fileName));
      await file.writeAsBytes(bytes);
      final box = context.findRenderObject() as RenderBox?;
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'image/png')],
          sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (e) {
      debugPrint('Quote share failed: $e');
      _failed();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final bytes = await _capture();
      if (bytes == null) return _failed();
      final uri = await FilePicker.saveFile(fileName: _fileName, bytes: bytes, mimeType: 'image/png');
      if (uri != null && mounted) {
        setState(() => _saved = true);
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) setState(() => _saved = false);
        });
      }
    } catch (e) {
      debugPrint('Quote save failed: $e');
      _failed();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: AppColors.fgHairline, borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 18),
              _header(),
              const SizedBox(height: 6),
              Text(l10n.tapCardToChangeStyles, style: GoogleFonts.sora(fontSize: 12, color: AppColors.figmaTextFaint)),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => setState(() => _style = (_style + 1) % _styles.length),
                child: RepaintBoundary(key: _cardKey, child: _card()),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: _editing ? _editPanel() : const SizedBox(width: double.infinity),
              ),
              const SizedBox(height: 28),
              _actions(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Expanded(
          child: Text(
            l10n.share,
            style: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.fg),
          ),
        ),
        Material(
          color: AppColors.fg.withValues(alpha: 0.08),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => Navigator.of(context).maybePop(),
            child: SizedBox(
              width: 44,
              height: 44,
              child: Icon(Icons.close_rounded, size: 22, color: AppColors.fg),
            ),
          ),
        ),
      ],
    );
  }

  Widget _card() {
    final s = _styles[_style];
    final quote = _textController.text.trim();
    final caption = _caption;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 26, 22, 24),
      decoration: BoxDecoration(
        color: s.background,
        gradient: s.gradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: _align == TextAlign.center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Text(
            '“$quote”',
            textAlign: _align,
            style: s.font(TextStyle(fontSize: 19, height: 1.3, color: s.text)),
          ),
          if (caption.isNotEmpty) ...[
            const SizedBox(height: 28),
            Text(
              caption,
              textAlign: _align,
              style: GoogleFonts.sora(fontSize: 14, color: s.caption),
            ),
          ],
        ],
      ),
    );
  }

  Widget _editPanel() {
    Widget toggle(String label, bool value, ValueChanged<bool> onChanged) => SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      dense: true,
      value: value,
      activeTrackColor: AppColors.figmaLime,
      title: Text(label, style: GoogleFonts.sora(fontSize: 14, color: AppColors.fg)),
      onChanged: (v) => setState(() => onChanged(v)),
    );

    Widget alignButton(TextAlign align, String asset) {
      final selected = _align == align;
      return InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => setState(() => _align = align),
        child: Container(
          width: 40,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.fg.withValues(alpha: 0.12) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: FigmaIcon(asset, width: 16, height: 16, color: selected ? AppColors.fg : AppColors.fgSubtle),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _textController,
            minLines: 2,
            maxLines: 6,
            onChanged: (_) => setState(() {}),
            style: GoogleFonts.sora(fontSize: 14, color: AppColors.fg),
            cursorColor: AppColors.figmaLime,
            decoration: InputDecoration(
              labelText: l10n.quoteText,
              labelStyle: GoogleFonts.sora(fontSize: 13, color: AppColors.fgSubtle),
              filled: true,
              fillColor: AppColors.fg.withValues(alpha: 0.05),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 6),
          if (_hasTitle) toggle(l10n.showBookTitle, _showTitle, (v) => _showTitle = v),
          if (_hasAuthor) toggle(l10n.showAuthor, _showAuthor, (v) => _showAuthor = v),
          Row(
            children: [
              Expanded(child: Text(l10n.alignText, style: GoogleFonts.sora(fontSize: 14, color: AppColors.fg))),
              alignButton(TextAlign.start, AssetConstants.iconAlignJustify),
              const SizedBox(width: 6),
              alignButton(TextAlign.center, AssetConstants.iconAlignCenter),
            ],
          ),
        ],
      ),
    );
  }

  Widget _actions() {
    final saveIcon = _saved
        ? Icon(Icons.check_rounded, size: 18, color: AppColors.figmaLime)
        : FigmaIcon(AssetConstants.iconQuoteSave, width: 16, height: 16, color: AppColors.fg);
    return Row(
      children: [
        _ActionButton(
          width: 56,
          tooltip: l10n.editQuoteCard,
          selected: _editing,
          onTap: () => setState(() => _editing = !_editing),
          child: FigmaIcon(
            AssetConstants.iconQuoteEdit,
            width: 15,
            height: 15,
            color: _editing ? AppColors.figmaLime : AppColors.fg,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _ActionButton(
            onTap: _busy ? null : _share,
            child: _label(FigmaIcon(AssetConstants.iconQuoteShare, width: 14, height: 16, color: AppColors.fg), l10n.share),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _ActionButton(
            onTap: _busy ? null : _save,
            child: _label(saveIcon, l10n.save),
          ),
        ),
      ],
    );
  }

  Widget _label(Widget icon, String text) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      icon,
      const SizedBox(width: 10),
      Text(text, style: GoogleFonts.sora(fontSize: 15, color: AppColors.fg)),
    ],
  );
}

class _ActionButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double? width;
  final String? tooltip;
  final bool selected;

  const _ActionButton({required this.child, required this.onTap, this.width, this.tooltip, this.selected = false});

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: AppColors.fg.withValues(alpha: selected ? 0.12 : 0.06),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: SizedBox(width: width, height: 52, child: Center(child: child)),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}
