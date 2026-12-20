import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ibsdiary/core/state/app_state.dart';
import 'package:ibsdiary/core/theme/app_theme.dart';
import 'package:ibsdiary/data/app_spec.dart';
import 'package:ibsdiary/features/report/report_page.dart';

/// A mean over one row must not sit silently beside a mean over two.
void main() {
  testWidgets('an average carries its count when the column is short',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'locale': 'en',
      'flags': '{}',
      'steps': <String>[],
      'entries':
          '[{"date":"2026-12-19T09:00:00.000","values":{"pain":4,"stool":"4"},"note":""},'
              '{"date":"2026-12-16T09:00:00.000","values":{"stool":"3"},"note":""}]',
    });
    final state = AppState();
    await state.load();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(spec),
      locale: const Locale('en'),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('en'), Locale('ar')],
      home: ReportPage(state: state),
    ));
    await tester.pump(const Duration(milliseconds: 200));
    // Pain is logged on one of the two days, so its mean says so.
    expect(find.textContaining('4 (1)'), findsOneWidget);
  });
}
