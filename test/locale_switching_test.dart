import 'package:aread/l10n/l10n.dart';
import 'package:aread/main.dart';
import 'package:aread/src/presentation/state/app_preferences.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('language overrides the device until system default is restored', (tester) async {
    final device = tester.binding.platformDispatcher;
    device.localesTestValue = const [Locale('ru')];
    addTearDown(device.clearLocalesTestValue);
    final prefs = AppPreferences.instance;

    Future<void> choose(String? code) async {
      // SQLite needs real async IO outside the widget test's fake clock.
      await tester.runAsync(() => prefs.setLanguage(code));
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(AreadApp(checkOnboardingComplete: () async => false));
    await tester.pumpAndSettle();
    expect(prefs.language, isNull);
    expect(find.text('Начать'), findsOneWidget);

    await choose('en');
    expect(find.text('Get Started'), findsOneWidget);
    device.localesTestValue = const [Locale('pt', 'BR')];
    await tester.pumpAndSettle();
    expect(l10n.localeName, 'en');

    await choose('es');
    expect(find.text('Empezar'), findsOneWidget);
    await choose(null);
    expect(find.text('Começar'), findsOneWidget);
    device.localesTestValue = const [Locale('en')];
    await tester.pumpAndSettle();
    expect(find.text('Get Started'), findsOneWidget);
  });
}
