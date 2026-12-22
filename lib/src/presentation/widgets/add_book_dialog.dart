import 'package:flutter/material.dart';
import '../../../l10n/l10n.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/asset_constants.dart';
import '../layout/adaptive_sheet.dart';
import '../theme/app_colors.dart';
import '../utils/book_import_actions.dart';
import 'app_chrome.dart';

/// Opens the "Import Books" sheet (a centered dialog on wide windows).
Future<void> showAddBookSheet(BuildContext context) {
  return showAdaptiveSheet<void>(
    context: context,
    backgroundColor: AppColors.figmaSurface,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => const AddBookSheet(),
  );
}

/// "+" → Import books: pick files (every supported format) or scan a
/// folder. Formats other than EPUB/PDF are converted to EPUB on import.
class AddBookSheet extends StatefulWidget {
  const AddBookSheet({super.key});

  @override
  State<AddBookSheet> createState() => _AddBookSheetState();
}

class _AddBookSheetState extends State<AddBookSheet> {
  bool _busy = false;

  Future<void> _run(Future<ImportOutcome> Function(BuildContext) action) async {
    setState(() => _busy = true);
    final navigator = Navigator.of(context);
    final outcome = await action(context);
    if (!mounted) return;
    setState(() => _busy = false);
    if (outcome.imported > 0) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 11, 24, 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 75,
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.figmaTextGhost,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.importBooks,
                          style: GoogleFonts.sora(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.fg),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          BookImportActions.supportedFormatsLabel,
                          style: GoogleFonts.sora(fontSize: 13, height: 1.5, color: AppColors.figmaTextMuted),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: _busy ? null : () => Navigator.of(context).pop(),
                  child: const FigmaIcon(AssetConstants.iconCloseCircle, width: 48, height: 48),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: _ImportButton(
                    primary: true,
                    busy: _busy,
                    label: _busy ? l10n.importing : l10n.addBooksPlus,
                    onPressed: _busy ? null : () => _run(BookImportActions.pickFiles),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ImportButton(
                    icon: AssetConstants.iconImportFolder,
                    label: l10n.importFolder,
                    onPressed: _busy ? null : () => _run(BookImportActions.scanFolder),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Lime filled (primary) or dark outlined button, 48 tall, 12 radius.
class _ImportButton extends StatelessWidget {
  final bool primary;
  final bool busy;
  final String? icon;
  final String label;
  final VoidCallback? onPressed;
  const _ImportButton({this.primary = false, this.busy = false, this.icon, required this.label, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final fg = primary ? Colors.black : AppColors.fg;
    final radius = BorderRadius.circular(12);
    return Material(
      color: primary ? AppColors.figmaLime : AppColors.fg.withValues(alpha: 0.03),
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: primary ? BorderSide.none : BorderSide(color: AppColors.fg.withValues(alpha: 0.08)),
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: radius,
        child: SizedBox(
          height: 48,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (busy) ...[
                SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: fg)),
                const SizedBox(width: 10),
              ] else if (icon != null) ...[
                FigmaIcon(icon!, width: 14, height: 14, color: fg),
                const SizedBox(width: 12),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.sora(fontSize: 14, fontWeight: FontWeight.w500, color: fg),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
