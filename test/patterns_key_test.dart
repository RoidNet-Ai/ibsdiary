import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ibsdiary/core/state/app_state.dart';
import 'package:ibsdiary/core/theme/app_theme.dart';
import 'package:ibsdiary/data/app_spec.dart';
import 'package:ibsdiary/features/patterns/patterns_page.dart';

Widget _host(AppState state, String lang) => MaterialApp(
      theme: buildTheme(spec),
      home: MediaQuery(
        data: const MediaQueryData(size: Size(390, 844)),
        child: Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: PatternsPage(state: state),
        ),
      ),
    );

Future<AppState> _state(String lang) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': lang,
    'flags': '{}',
    'entries':
        '[{"date":"2026-12-17T09:00:00.000","values":{"pain":6,"bloating":5},"note":"Bread"},'
            '{"date":"2026-12-18T09:00:00.000","values":{"pain":2,"bloating":2},"note":"Rice"}]',
  });
  final state = AppState();
  await state.load();
  return state;
}

void main() {
  for (final lang in ['en', 'ar']) {
    testWidgets('the chart says what its colours mean ($lang)', (tester) async {
      final state = await _state(lang);
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_host(state, lang));
      await tester.pumpAndSettle();

      final key = lang == 'ar'
          ? ['يوم أهدأ', 'يوم عادي', 'من أسوأ أيامك', 'بلا تسجيل']
          : ['quieter day', 'middling day', 'one of your worse days', 'no entry'];
      for (final label in key) {
        expect(find.textContaining(label), findsWidgets, reason: label);
      }
    });
  }
}
