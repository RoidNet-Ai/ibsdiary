import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ibsdiary/app.dart';
import 'package:ibsdiary/core/state/app_state.dart';
import 'package:ibsdiary/core/theme/app_theme.dart';
import 'package:ibsdiary/data/app_spec.dart';
import 'package:ibsdiary/features/log/log_page.dart';

void main() {
  testWidgets('log wizard asks one question per page and saves',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'locale': 'en',
      'flags': '{"log_explained":"1"}',
    });
    final state = AppState();
    await state.load();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(spec),
      home: LogPage(state: state),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('log_today_button')));
    await tester.pumpAndSettle();

    // One question only on the first page.
    expect(find.text('How is your tummy pain today?'), findsOneWidget);
    expect(find.text('How bloated do you feel today?'), findsNothing);

    // Walk every question to the review page, then save.
    for (var i = 0; i < 12; i++) {
      if (find.text('Review and save').evaluate().isNotEmpty) break;
      await tester.tap(find.byKey(const Key('wizard_next')));
      await tester.pumpAndSettle();
    }
    expect(find.text('Review and save'), findsOneWidget);
    await tester.tap(find.byKey(const Key('wizard_next')));
    await tester.pumpAndSettle();
    expect(state.entries, hasLength(1));
    expect(state.entries.first.values['pain'], isNotNull);
    expect(state.entries.first.values['stool'], isNotNull);
  });

  testWidgets('onboarding is one question per page with disclaimer',
      (tester) async {
    SharedPreferences.setMockInitialValues({'locale': 'en'});
    final state = AppState();
    await state.load();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(AppRoot(state: state));
    await tester.pumpAndSettle();
    expect(find.text(spec.nameEn), findsOneWidget);
    expect(find.text('What is your language?'), findsOneWidget);

    await tester.tap(find.byKey(const Key('onboarding_next')));
    await tester.pumpAndSettle();
    expect(find.text('What is your goal?'), findsOneWidget);

    await tester.tap(find.byKey(const Key('onboarding_next')));
    await tester.pumpAndSettle();
    expect(find.text('Where are you now?'), findsOneWidget);

    await tester.tap(find.byKey(const Key('onboarding_next')));
    await tester.pumpAndSettle();
    expect(find.textContaining('not a medical device'), findsOneWidget);
  });
}
