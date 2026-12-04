import 'package:aread/src/presentation/widgets/main_tab_swipe_forwarder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pump(
  WidgetTester tester, {
  required ValueChanged<int> onSwipe,
  int initialPage = 0,
  Widget? firstPage,
  bool enabled = true,
}) async {
  final controller = PageController(initialPage: initialPage);
  addTearDown(controller.dispose);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: MainTabSwipeForwarder(
          onSwipeMainTab: onSwipe,
          enabled: enabled,
          child: PageView(
            controller: controller,
            children: [
              firstPage ?? const SizedBox.expand(),
              const SizedBox.expand(),
            ],
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('outward swipe on the first page asks for the previous main tab', (tester) async {
    int? direction;
    await _pump(tester, onSwipe: (d) => direction = d);

    await tester.fling(find.byType(PageView), const Offset(400, 0), 1000);
    await tester.pumpAndSettle();

    expect(direction, -1);
  });

  testWidgets('outward swipe on the last page asks for the next main tab', (tester) async {
    int? direction;
    await _pump(tester, onSwipe: (d) => direction = d, initialPage: 1);

    await tester.fling(find.byType(PageView), const Offset(-400, 0), 1000);
    await tester.pumpAndSettle();

    expect(direction, 1);
  });

  testWidgets('inward swipe on the first page stays in the inner pager', (tester) async {
    int? direction;
    await _pump(tester, onSwipe: (d) => direction = d);

    await tester.fling(find.byType(PageView), const Offset(-400, 0), 1000);
    await tester.pumpAndSettle();

    expect(direction, isNull);
  });

  testWidgets('horizontal carousels inside a page keep their swipe', (tester) async {
    int? direction;
    await _pump(
      tester,
      onSwipe: (d) => direction = d,
      firstPage: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (var i = 0; i < 10; i++) const SizedBox(width: 120, height: 120),
        ],
      ),
    );

    await tester.fling(find.byType(ListView), const Offset(400, 0), 1000);
    await tester.pumpAndSettle();

    expect(direction, isNull);
  });

  testWidgets('does not forward while disabled', (tester) async {
    int? direction;
    await _pump(tester, onSwipe: (d) => direction = d, enabled: false);

    await tester.fling(find.byType(PageView), const Offset(400, 0), 1000);
    await tester.pumpAndSettle();

    expect(direction, isNull);
  });

  testWidgets('toggling enabled keeps the inner pager where it was', (tester) async {
    final controller = PageController();
    addTearDown(controller.dispose);

    Widget build({required bool enabled}) => MaterialApp(
          home: Scaffold(
            body: MainTabSwipeForwarder(
              onSwipeMainTab: (_) {},
              enabled: enabled,
              child: PageView(
                controller: controller,
                children: const [
                  SizedBox.expand(),
                  SizedBox.expand(),
                ],
              ),
            ),
          ),
        );

    await tester.pumpWidget(build(enabled: true));
    controller.jumpToPage(1);
    await tester.pumpAndSettle();
    expect(controller.page, 1);

    await tester.pumpWidget(build(enabled: false));
    await tester.pump();
    expect(controller.page, 1);

    await tester.pumpWidget(build(enabled: true));
    await tester.pump();
    expect(controller.page, 1);
  });
}
