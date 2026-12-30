import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ibsdiary/app.dart';
import 'package:ibsdiary/core/state/app_state.dart';
import 'package:ibsdiary/core/theme/app_theme.dart';
import 'package:ibsdiary/data/app_spec.dart';
import 'package:ibsdiary/features/home/home_page.dart';

/// Owner rule (2026-12-30): a language name never breaks across lines
/// (العرب/ية, Engl/ish) when its card is selected, and home door labels
/// wrap in full instead of truncating with an ellipsis.
void main() {
  Future<AppState> loadState(Map<String, Object> values) async {
    SharedPreferences.setMockInitialValues(values);
    final state = AppState();
    await state.load();
    return state;
  }

  void narrowLargeText(WidgetTester tester, {double height = 720}) {
    tester.view.physicalSize = Size(360, height);
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    });
  }

  void expectOneLine(WidgetTester tester, String label) {
    final finder = find.text(label);
    expect(finder, findsOneWidget, reason: label);
    final widget = tester.widget<Text>(finder);
    expect(widget.softWrap, isFalse, reason: '$label must not wrap');
    expect(widget.maxLines, 1, reason: '$label must be one line');
    // One rendered line at 18dp x1.3 text scale is well under 40dp;
    // a wrapped two-line label would be roughly double that.
    expect(tester.getSize(finder).height, lessThan(40),
        reason: '$label rendered on more than one line');
  }

  testWidgets(
      'language names stay on one line at 360dp, text scale 1.3, '
      'in both selected states', (tester) async {
    narrowLargeText(tester);
    final state = await loadState({'locale': 'ar', 'flags': '{}'});
    await tester.pumpWidget(AppRoot(state: state));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);

    // Arabic selected: the check badge must not squeeze either name.
    expectOneLine(tester, 'العربية');
    expectOneLine(tester, 'English');

    // English selected: same guarantee the other way round.
    await tester.tap(find.text('English'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);
    expectOneLine(tester, 'العربية');
    expectOneLine(tester, 'English');

    await tester.tap(find.text('العربية'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);
    expectOneLine(tester, 'العربية');
    expectOneLine(tester, 'English');
  });

  testWidgets(
      'home doors wrap in full with no ellipsis at 360dp, text scale 1.3, '
      'in Arabic', (tester) async {
    narrowLargeText(tester, height: 1800);
    final state = await loadState(
        {'onboarded': true, 'locale': 'ar', 'flags': '{}'});
    await tester.pumpWidget(
      MaterialApp(
        theme: buildTheme(spec),
        home: MediaQuery(
          data: const MediaQueryData(
              size: Size(360, 1800), textScaler: TextScaler.linear(1.3)),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: HomePage(state: state),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);

    // Every door title and subtitle is present in full.
    for (final label in [
      'الأنماط',
      'ما الذي يزعجك؟',
      'تطور الأعراض',
      'أعراضك في آخر أسبوعين',
      'الأطعمة',
      'البرنامج',
      'مراحل الفودماب بالترتيب',
      'ملخص الأسبوعين',
      'ملخص جاهز للإرسال',
      'الدليل',
      'شرح بسيط وسهل',
    ]) {
      expect(find.text(label), findsWidgets, reason: label);
    }
    expect(find.textContaining('صنفاً والكمية المناسبة'), findsOneWidget);

    // No text on the home screen truncates with an ellipsis.
    for (final element in find.byType(Text).evaluate()) {
      final widget = element.widget as Text;
      expect(widget.overflow, isNot(TextOverflow.ellipsis),
          reason: '"${widget.data}" truncates with an ellipsis');
    }
  });
}
