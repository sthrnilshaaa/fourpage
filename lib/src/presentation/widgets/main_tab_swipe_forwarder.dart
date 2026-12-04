import 'package:flutter/widgets.dart';

/// Lets a nested horizontal [PageView] hand a swipe off to the app's main tab
/// pager once the gesture runs past its first or last page.
///
/// Only the wrapped [PageView]'s own scroll notifications (`depth == 0`) are
/// considered, so swipes on horizontal carousels or vertical lists inside a
/// page keep their normal behaviour instead of changing tabs.
class MainTabSwipeForwarder extends StatelessWidget {
  /// Called with -1 for the previous main tab and 1 for the next one.
  final ValueChanged<int>? onSwipeMainTab;

  /// Set to false to leave gestures untouched, e.g. on the desktop layouts.
  final bool enabled;

  final Widget child;

  const MainTabSwipeForwarder({
    super.key,
    required this.child,
    this.onSwipeMainTab,
    this.enabled = true,
  });

  static const double _minFlingVelocity = 300;

  @override
  Widget build(BuildContext context) {
    // Always keep the listener in the tree. Swapping between listener/no
    // listener would rebuild the wrapped PageView and could reset its page.
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        final onSwipe = onSwipeMainTab;
        if (!enabled || onSwipe == null) return false;
        if (notification.depth != 0 || notification is! ScrollEndNotification) {
          return false;
        }

        final velocity =
            notification.dragDetails?.velocity.pixelsPerSecond.dx ?? 0;
        if (velocity.abs() < _minFlingVelocity) return false;

        // The extents are zero (or negative while bouncing) at the ends.
        final atFirstPage = notification.metrics.extentBefore <= 0;
        final atLastPage = notification.metrics.extentAfter <= 0;

        if (atFirstPage && velocity > 0) {
          onSwipe(-1);
        } else if (atLastPage && velocity < 0) {
          onSwipe(1);
        }
        return false;
      },
      child: child,
    );
  }
}
