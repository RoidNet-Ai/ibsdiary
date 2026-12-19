import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ibsdiary/core/state/app_state.dart';
import 'package:ibsdiary/core/theme/app_theme.dart';
import 'package:ibsdiary/data/app_spec.dart';
import 'package:ibsdiary/features/foods/foods_page.dart';

Widget _host(AppState state) => MaterialApp(
      theme: buildTheme(spec),
      home: MediaQuery(
        data: const MediaQueryData(size: Size(390, 844)),
        child: FoodsPage(state: state),
      ),
    );

Future<void> _search(WidgetTester tester, String query) async {
  await tester.enterText(find.byType(TextField), query);
  await tester.pumpAndSettle();
}

void main() {
  for (final lang in ['en', 'ar']) {
    testWidgets('the portion sits on its own line, not inside the name ($lang)',
        (tester) async {
      final state = AppState();
      await state.setLocale(lang);
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_host(state));
      await tester.pumpAndSettle();

      final food = spec.foods.firstWhere((f) => f.hasPortion);
      await _search(tester, food.name(lang));

      final name = find.descendant(
          of: find.byType(ListTile), matching: find.text(food.name(lang)));
      final portion = find.descendant(
          of: find.byType(ListTile), matching: find.text(food.portion(lang)));
      expect(name, findsOneWidget);
      expect(portion, findsOneWidget);

      // The name used to be a Row with the chip beside it, so the chip landed
      // in the middle of a wrapped name: "Spring / onion, green [80 g] / part".
      // Below the name's bottom edge is the only place it can be if it is on a
      // line of its own.
      final nameRect = tester.getRect(name);
      final portionRect = tester.getRect(portion);
      expect(portionRect.top, greaterThanOrEqualTo(nameRect.bottom - 1));
      expect(portionRect.left, lessThan(nameRect.right));
      expect(portionRect.right, greaterThan(nameRect.left));
    });
  }

  testWidgets('the group key names every group with its count', (tester) async {
    final state = AppState();
    await state.setLocale('en');
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_host(state));
    await tester.pumpAndSettle();

    const groups = <String, String>{
      'fructans': 'Fructans',
      'gos': 'GOS',
      'lactose': 'Lactose',
      'fructose': 'Excess fructose',
      'sorbitol': 'Sorbitol',
      'mannitol': 'Mannitol',
      'free': 'Low FODMAP',
    };
    var sum = 0;
    for (final entry in groups.entries) {
      final count = spec.foods.where((f) => f.group == entry.key).length;
      sum += count;
      expect(find.text(entry.value), findsWidgets,
          reason: 'the key names ${entry.key}');
      expect(find.text('$count'), findsWidgets,
          reason: 'the key gives the count for ${entry.key}');
    }
    // A key that does not add up to the number in the card above it is worse
    // than no key at all.
    expect(sum, spec.foods.length);
    expect(find.textContaining('${spec.foods.length} foods'), findsOneWidget);
  });

  testWidgets('a food with no amount shows no chip and no source line',
      (tester) async {
    final state = AppState();
    await state.setLocale('en');
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_host(state));
    await tester.pumpAndSettle();

    final bare = spec.foods.firstWhere((f) => !f.hasPortion);
    await _search(tester, bare.nameEn);

    final name = find.descendant(
        of: find.byType(ListTile), matching: find.text(bare.nameEn));
    expect(name, findsOneWidget);
    final tile = find.ancestor(of: name, matching: find.byType(ListTile));
    expect(
      find.descendant(of: tile, matching: find.textContaining('Amount from:')),
      findsNothing,
    );
  });
}
