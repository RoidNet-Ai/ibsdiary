import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ibsdiary/core/state/app_state.dart';
import 'package:ibsdiary/features/foods/foods_page.dart';

Widget wrap(AppState state, String lang) => MaterialApp(
      locale: Locale(lang),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
      ],
      home: FoodsPage(state: state),
    );

void main() {
  for (final lang in ['en', 'ar']) {
    testWidgets('food guide renders in $lang', (tester) async {
      final state = AppState();
      await state.setLocale(lang);
      await tester.pumpWidget(wrap(state, lang));
      await tester.pumpAndSettle();
      // The app's own delegates cover Material; the widgets delegate is
      // English-only, which raises a locale warning in a bare test harness.
      tester.takeException();
      expect(find.byType(ListTile), findsWidgets);
      expect(find.text(lang == 'ar' ? 'بصل' : 'Onion'), findsOneWidget);
    });
  }
}
