import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import '../../../l10n/l10n.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/asset_constants.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme_controller.dart';
import '../layout/app_nav_rail.dart';
import '../layout/browse_insets.dart';
import '../platform/app_haptics.dart';
import '../layout/window_class.dart';
import '../widgets/app_chrome.dart';
import '../widgets/update_dialog.dart';
import 'home_screen.dart';
import 'library_screen.dart';
import 'saved_screen.dart';
import 'search_screen.dart';
import 'settings_screen.dart';

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  static MainNavigationShellState? maybeOf(BuildContext context) =>
      context.findAncestorStateOfType<MainNavigationShellState>();

  @override
  State<MainNavigationShell> createState() => MainNavigationShellState();
}

class MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;
  bool _searchOpen = false;

  /// True while a tap or a forwarded swipe drives the pager, so the nav pill
  /// doesn't flick through intermediate pages and haptics fire once.
  bool _programmaticPageChange = false;

  Timer? _updateCheck;
  AppLifecycleListener? _lifecycle;

  late final PageController _mainPages;
  late final List<Widget> _screens;
  late final List<Widget> _pages;

  // Keeps each tab's state when the window crosses a breakpoint.
  final _contentKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _mainPages = PageController();
    _screens = [
      const HomeScreen(),
      LibraryScreen(onSwipeMainTab: _swipeMainTab),
      SavedScreen(onSwipeMainTab: _swipeMainTab),
      const SettingsScreen(),
    ];
    _pages = [for (final screen in _screens) _KeepAlivePage(child: screen)];
    _mainPages.addListener(_syncPillToPage);

    // Once per app open, a few seconds after start so it doesn't compete
    // with the library loading.
    _lifecycle = AppLifecycleListener(onResume: () {
      // Tapped the update notification while the app was in the background.
      if (mounted) handleUpdateNotificationTap(context);
    });
    _updateCheck = Timer(const Duration(seconds: 4), () {
      if (mounted) autoCheckForUpdates(context);
    });
  }

  @override
  void dispose() {
    _mainPages.removeListener(_syncPillToPage);
    _mainPages.dispose();
    _updateCheck?.cancel();
    _lifecycle?.dispose();
    super.dispose();
  }

  /// Shows search over the current tab, keeping the bottom nav in place.
  void openSearch() => setState(() => _searchOpen = true);

  void closeSearch() => setState(() => _searchOpen = false);

  void _selectTab(int index) {
    AppHaptics.tick();
    _programmaticPageChange = true;
    setState(() {
      _currentIndex = index;
      _searchOpen = false;
    });
    if (_mainPages.hasClients) _mainPages.jumpToPage(index);
    // Restore swipe tracking after the jump's scroll notifications.
    WidgetsBinding.instance.addPostFrameCallback((_) => _programmaticPageChange = false);
  }

  /// Keeps the nav pill in step with the pager while the user drags it.
  void _syncPillToPage() {
    if (_programmaticPageChange || !_mainPages.hasClients || _mainPages.positions.length != 1) {
      return;
    }
    final page = _mainPages.page;
    if (page == null) return;
    final index = page.round().clamp(0, _screens.length - 1);
    if (index != _currentIndex) setState(() => _currentIndex = index);
  }

  void _onPageChanged(int index) {
    if (_programmaticPageChange) return;
    AppHaptics.tick();
    if (_currentIndex != index || _searchOpen) {
      setState(() {
        _currentIndex = index;
        _searchOpen = false;
      });
    }
  }

  /// Moves one main tab left (-1) or right (1). Library and Saved call this
  /// when their inner pager hits its first/last page and the swipe continues.
  void _swipeMainTab(int direction) {
    if (!mounted || !context.windowClass.isCompact || _searchOpen) return;
    final target = (_currentIndex + direction).clamp(0, _screens.length - 1);
    if (target == _currentIndex) return;

    AppHaptics.tick();
    _programmaticPageChange = true;
    setState(() => _currentIndex = target);

    if (!_mainPages.hasClients) {
      _programmaticPageChange = false;
      return;
    }
    _mainPages
        .animateToPage(target, duration: _animationDuration, curve: Curves.easeOutCubic)
        .whenComplete(() => _programmaticPageChange = false);
  }

  // Icons exported from the Figma nav ("Frame 707").
  final List<NavDestination> _tabs = [
    NavDestination(
      label: l10n.home,
      icon: AssetConstants.navHome,
      activeIcon: AssetConstants.navHomeActive,
      size: const Size(25.3, 25.3),
    ),
    NavDestination(
      label: l10n.library,
      icon: AssetConstants.navLibrary,
      activeIcon: AssetConstants.navLibraryActive,
      size: const Size(24.9, 24.9),
    ),
    NavDestination(
      label: l10n.saved,
      icon: AssetConstants.navSaved,
      activeIcon: AssetConstants.navSavedActive,
      size: const Size(22.1, 24.9),
    ),
    NavDestination(
      label: l10n.settings,
      icon: AssetConstants.navSettings,
      activeIcon: AssetConstants.navSettingsActive,
      size: const Size(22.1, 24.9),
    ),
  ];

  // Figma: 252x68 pill, 8pt inner padding, four 55x54 slots 5pt apart, and a
  // 25pt label pill 6pt above it, the whole thing 36pt off the bottom edge
  // over a 170pt fade to the page background.
  static const _pillWidth = 252.0;
  static const _pillHeight = compactNavPillHeight;
  static const _pillPadding = 8.0;
  static const _slotWidth = 55.0;
  static const _slotHeight = 54.0;
  static const _slotGap = 5.0;
  static const _labelHeight = compactNavLabelHeight;
  static const _labelGap = compactNavLabelGap;
  static const _bottomInset = compactNavBottomInset;
  static const _animationDuration = Duration(milliseconds: 260);

  double _slotCenter(int index) =>
      _pillPadding + index * (_slotWidth + _slotGap) + _slotWidth / 2;

  @override
  Widget build(BuildContext context) {
    final windowClass = context.windowClass;
    if (!windowClass.isCompact) return _buildWithRail(windowClass);
    return _buildCompact(context);
  }

  Widget _searchOverlay() => Positioned.fill(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: _searchOpen
              ? SearchScreen(key: const ValueKey('search'), onClose: closeSearch)
              : const SizedBox.shrink(),
        ),
      );

  /// The four tabs as one horizontal pager. Swipes are enabled only in the
  /// compact layout; the rail layouts navigate with taps instead.
  Widget _buildPager({required bool scrollable}) => PageView(
        key: _contentKey,
        controller: _mainPages,
        // No swiping behind the search overlay; it should feel like a separate
        // surface on top of the current tab.
        physics: scrollable && !_searchOpen ? null : const NeverScrollableScrollPhysics(),
        // Builds the neighbouring tab early so the first swipe doesn't hitch.
        allowImplicitScrolling: scrollable && !_searchOpen,
        onPageChanged: _onPageChanged,
        children: _pages,
      );

  /// Medium/expanded: left rail or sidebar, content beside it, no pill.
  Widget _buildWithRail(WindowClass windowClass) {
    return PopScope(
      canPop: !_searchOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _searchOpen) closeSearch();
      },
      child: Scaffold(
        backgroundColor: AppColors.figmaBackground,
        body: Row(
          children: [
            AppNavRail(
              destinations: _tabs,
              selectedIndex: _currentIndex,
              onSelected: _selectTab,
              extended: windowClass.isExpanded,
            ),
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(child: _buildPager(scrollable: false)),
                  _searchOverlay(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompact(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    // Keep the design's 36pt gap on phones without a gesture inset, but don't
    // stack it on top of a large system inset either.
    final bottom = bottomPadding > _bottomInset ? bottomPadding : _bottomInset;

    return PopScope(
      canPop: !_searchOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _searchOpen) closeSearch();
      },
      child: Scaffold(
        backgroundColor: AppColors.figmaBackground,
        // Let the keyboard cover the floating nav (Search) instead of
        // shoving it up over the results.
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            Positioned.fill(child: _buildPager(scrollable: true)),

            // Search sits over the tab content (not pushed as a route) so the
            // nav bar stays visible, matching the Figma Search_page.
            _searchOverlay(),

            // Bottom fade so list content dissolves under the floating nav.
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: compactNavClearance + 20 + (bottom - _bottomInset),
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [AppColors.figmaBackground, AppColors.figmaBackground.withValues(alpha: 0)],
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: bottom,
              child: Center(
                child: SizedBox(
                  width: _pillWidth,
                  height: _pillHeight + _labelGap + _labelHeight,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Floating label pill - slides to sit above the active tab.
                      AnimatedPositioned(
                        duration: _animationDuration,
                        curve: Curves.easeOutCubic,
                        top: 0,
                        left: _slotCenter(_currentIndex) - 50,
                        width: 100,
                        height: _labelHeight,
                        child: Center(
                          child: _FrostedPill(
                            radius: 25,
                            hug: true,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              // widthFactor 1: hug the label (67pt for "Home")
                              // instead of filling the 100pt slot.
                              child: Center(
                                widthFactor: 1,
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 180),
                                  // The pill below owns the accessible name
                                  // and selected state for each destination.
                                  child: ExcludeSemantics(
                                    child: Text(
                                      _tabs[_currentIndex].label,
                                      key: ValueKey(_currentIndex),
                                      style: GoogleFonts.sora(
                                        fontSize: 13,
                                        height: 1,
                                        letterSpacing: -0.26,
                                        color: AppColors.figmaTextFaint,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: _pillHeight,
                        child: _FrostedPill(
                          radius: 25,
                          borderColor: Colors.black.withValues(alpha: 0.1),
                          child: Stack(
                            children: [
                              // Active slot highlight (lime @10%, 20pt radius).
                              AnimatedPositioned(
                                duration: _animationDuration,
                                curve: Curves.easeOutCubic,
                                left:
                                    _pillPadding -
                                    1 +
                                    _currentIndex * (_slotWidth + _slotGap),
                                top: (_pillHeight - 2 - _slotHeight) / 2,
                                width: _slotWidth,
                                height: _slotHeight,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: AppColors.figmaLime.withValues(
                                      alpha: 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                              for (var i = 0; i < _tabs.length; i++)
                                Positioned(
                                  left:
                                      _pillPadding -
                                      1 +
                                      i * (_slotWidth + _slotGap),
                                  top: (_pillHeight - 2 - _slotHeight) / 2,
                                  width: _slotWidth,
                                  height: _slotHeight,
                                  child: Semantics(
                                    button: true,
                                    selected: i == _currentIndex,
                                    label: _tabs[i].label,
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () => _selectTab(i),
                                      child: Center(
                                        child: AnimatedSwitcher(
                                          duration: const Duration(
                                            milliseconds: 180,
                                          ),
                                          child: FigmaIcon(
                                            i == _currentIndex
                                                ? _tabs[i].activeIcon
                                                : _tabs[i].icon,
                                            key: ValueKey(
                                              '${i}_${i == _currentIndex}',
                                            ),
                                            width: _tabs[i].size.width,
                                            height: _tabs[i].size.height,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Keeps a tab's state alive while it is scrolled off-screen in the pager.
class _KeepAlivePage extends StatefulWidget {
  final Widget child;

  const _KeepAlivePage({required this.child});

  @override
  State<_KeepAlivePage> createState() => _KeepAlivePageState();
}

class _KeepAlivePageState extends State<_KeepAlivePage> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}

/// #161616 pill with the design's 30pt backdrop blur.
class _FrostedPill extends StatelessWidget {
  final double radius;
  final Color? borderColor;
  final Widget child;

  /// Size to the child instead of filling the parent (the tab label pill).
  final bool hug;

  const _FrostedPill({
    required this.radius,
    required this.child,
    this.borderColor,
    this.hug = false,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          alignment: hug ? null : Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.figmaSurface,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: borderColor ??
                  (AppThemeController.instance.isLight ? AppColors.fgHairline : Colors.black.withValues(alpha: 0.05)),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
