import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ibsdiary/core/l10n/digits.dart';
import 'package:ibsdiary/core/state/app_state.dart';
import 'package:ibsdiary/core/theme/app_theme.dart';
import 'package:ibsdiary/data/app_spec.dart';
import 'package:ibsdiary/features/log/log_page.dart';

Widget _host(AppState state, String lang) => MaterialApp(
      theme: buildTheme(spec),
      home: MediaQuery(
        data: const MediaQueryData(size: Size(390, 844)),
        child: Directionality(
          textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: LogPage(state: state),
        ),
      ),
    );

Future<AppState> _state(String lang) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': lang,
    'flags': '{}',
    'entries': '[{"date":"2026-12-18T09:15:00.000","values":{"pain":4},"note":"Bread at lunch"}]',
  });
  final state = AppState();
  await state.load();
  return state;
}

void main() {
  for (final lang in ['en', 'ar']) {
    testWidgets('a history row is dated in words, not in ISO ($lang)',
        (tester) async {
      final state = await _state(lang);
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_host(state, lang));
      await tester.pumpAndSettle();

      final expected = readableDate(DateTime(2026, 12, 18), lang);
      expect(find.text(expected), findsOneWidget);
      // The stored form is a machine's date. It was on every row.
      final iso = RegExp(r'\d{4}-\d{2}-\d{2}');
      final texts = tester
          .widgetList<Text>(find.byType(Text))
          .map((widget) => widget.data ?? '');
      expect(texts.where(iso.hasMatch), isEmpty);
    });
  }

  testWidgets('edit and delete are clear text buttons, delete confirms',
      (tester) async {
    final state = await _state('en');
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_host(state, 'en'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(TextButton, 'Edit'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Delete'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Delete'));
    await tester.pumpAndSettle();
    // Confirmation names the entry date before anything is deleted.
    expect(find.text('Delete this entry?'), findsOneWidget);
    expect(state.entries, hasLength(1));

    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(state.entries, isEmpty);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(state.entries, hasLength(1));
    expect(state.entries.first.note, 'Bread at lunch');
  });
}
