// Store-art captures, not regression goldens.
//
// These frames feed store/screenshots/tools/render.py. Every frame is the app's
// own widget tree drawn at phone size and written straight to PNG: nothing is
// compared by the suite, nothing is painted into the image.
//
//   flutter test test/store_shots_test.dart
//
// The diary is seeded through the same prefs keys the app reads, so the board
// carries real verdicts and the log carries two weeks of real days. The fonts
// come from store/fonts, because this app ships no font assets and a widget
// test draws Arabic as empty boxes without them.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ibsdiary/app.dart';
import 'package:ibsdiary/core/state/app_state.dart';
import 'package:ibsdiary/core/theme/app_theme.dart';
import 'package:ibsdiary/data/app_spec.dart';
import 'package:ibsdiary/features/foods/foods_page.dart';
import 'package:ibsdiary/features/guide/guide_page.dart';
import 'package:ibsdiary/features/log/log_page.dart';
import 'package:ibsdiary/features/patterns/patterns_page.dart';
import 'package:ibsdiary/features/program/program_page.dart';
import 'package:ibsdiary/features/report/report_page.dart';

/// A fixed today, so the frames say the same dates whenever they are shot.
final _today = DateTime(2026, 12, 20);

const _triggersEn = [
  'Onion', 'Garlic', 'Lentils', 'Apple', 'Milk', 'Wheat bread', 'Chickpeas',
  'Onion', 'Pear', 'Yoghurt', 'Garlic', 'Lentils', 'Onion', 'Honey',
];
const _triggersAr = [
  'بصل', 'ثوم', 'عدس', 'تفاح', 'حليب', 'خبز قمح', 'حمص',
  'بصل', 'كمثرى', 'زبادي', 'ثوم', 'عدس', 'بصل', 'عسل',
];
const _pain = [7, 6, 6, 4, 3, 7, 5, 4, 3, 2, 5, 4, 3, 2];
const _bloat = [6, 6, 5, 4, 2, 6, 5, 3, 3, 2, 4, 4, 2, 2];
const _stool = ['6', '6', '5', '4', '4', '6', '5', '4', '4', '3', '5', '4', '4', '3'];
const _stress = [5, 6, 4, 3, 2, 5, 4, 3, 3, 2, 4, 3, 3, 2];

/// Two weeks of a real diary: one day each, newest first, with the foods that
/// are actually in the person's diet so the patterns screen has something to
/// rank.
List<Map<String, Object?>> _entries(bool arabic) {
  final triggers = arabic ? _triggersAr : _triggersEn;
  return List<Map<String, Object?>>.generate(14, (i) {
    final day = _today.subtract(Duration(days: i));
    return {
      'date': DateTime(day.year, day.month, day.day, 9).toIso8601String(),
      'values': {
        'pain': _pain[i],
        'bloating': _bloat[i],
        'stool': _stool[i],
        'trigger': triggers[i],
        'stress': _stress[i],
      },
      'note': '',
    };
  });
}

/// The reintroduction board after a fortnight: two groups judged, one under
/// test, the rest still to come.
const _flags = <String, String>{
  'fodmap_fructans': 'avoid',
  'fodmap_gos': 'avoid',
  'fodmap_lactose': 'tolerated',
  'fodmap_fructose': 'testing',
};

String captureDir() {
  var d = Directory.current;
  for (var i = 0; i < 4; i++) {
    if (Directory('${d.path}/store').existsSync()) return '${d.path}/store/captures';
    d = d.parent;
  }
  return 'store/captures';
}

Future<ByteData> _fontBytes(String name) async {
  final bytes = await File('store/fonts/$name').readAsBytes();
  return ByteData.view(Uint8List.fromList(bytes).buffer);
}

Future<void> _loadFonts() async {
  // This app sets no font family of its own: the theme falls back to
  // ['Noto Sans Arabic', 'Noto Naskh Arabic'], and the Latin face is whatever
  // the platform calls Roboto. A widget test has neither, so both names are
  // loaded here, from store/fonts, or every glyph in the capture is a box.
  final latin = FontLoader('Roboto')
    ..addFont(_fontBytes('NotoSans-Regular.ttf'))
    ..addFont(_fontBytes('NotoSans-Bold.ttf'));
  await latin.load();
  final arabic = FontLoader('Noto Sans Arabic')
    ..addFont(_fontBytes('Almarai-Regular.ttf'))
    ..addFont(_fontBytes('Almarai-Bold.ttf'))
    ..addFont(_fontBytes('Almarai-ExtraBold.ttf'));
  await arabic.load();
  final naskh = FontLoader('Noto Naskh Arabic')
    ..addFont(_fontBytes('Almarai-Regular.ttf'))
    ..addFont(_fontBytes('Almarai-Bold.ttf'));
  await naskh.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}

Future<AppState> _boot({required bool arabic}) async {
  SharedPreferences.resetStatic();
  SharedPreferences.setMockInitialValues({
    'locale': arabic ? 'ar' : 'en',
    'entries': jsonEncode(_entries(arabic)),
    'steps': _doneSteps(),
    'onboarded': true,
    'example_cleared': true,
    'flags': jsonEncode({
      ..._flags,
      'programme_start':
          DateTime(_today.year, _today.month, _today.day - 10).toIso8601String(),
    }),
  });
  final state = AppState();
  await state.load();
  return state;
}

/// Week one behind her, week two begun: the programme screen has both states.
List<String> _doneSteps() {
  final done = <String>[];
  for (var w = 0; w < spec.weeks.length; w++) {
    for (var s = 0; s < spec.weeks[w].steps.length; s++) {
      if (w == 0 || (w == 1 && s < 3)) done.add('w${w}s$s');
    }
  }
  return done;
}

Future<void> _shoot(WidgetTester tester, GlobalKey key, String name) async {
  final path = '${captureDir()}/$name.png';
  if (File(path).existsSync()) return;
  final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 3.0);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File(path).writeAsBytesSync(bytes!.buffer.asUint8List());
    image.dispose();
  });
}

Widget _wrap(AppState state, Widget page) {
  final arabic = state.lang == 'ar';
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildTheme(spec),
    locale: arabic ? const Locale('ar') : const Locale('en'),
    supportedLocales: const [Locale('en'), Locale('ar')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    builder: (context, child) => Directionality(
      textDirection: arabic ? TextDirection.rtl : TextDirection.ltr,
      child: child ?? const SizedBox.shrink(),
    ),
    home: page,
  );
}

Future<void> _pumpPage(
  WidgetTester tester,
  AppState state,
  GlobalKey key,
  Widget page,
) async {
  await tester.pumpWidget(
    RepaintBoundary(key: key, child: _wrap(state, page)),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

void main() {
  // The test renderer draws shadows as solid shapes by default, which turns a
  // soft card shadow into a black ring. Draw the real shadow.
  debugDisableShadows = false;

  setUpAll(() async {
    Directory(captureDir()).createSync(recursive: true);
    await _loadFonts();
  });

  // One test, two boots: a second test in the same file hangs on the prefs
  // instance the first one completed.
  testWidgets('capture en and ar frames', (tester) async {
    debugDisableShadows = false;
    addTearDown(() => debugDisableShadows = true);
    tester.view.physicalSize = const Size(1170, 2900);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final arabic in [false, true]) {
      final suffix = arabic ? '_ar' : '';
      final state = await _boot(arabic: arabic);

      // The home screen as the app opens it: the reintroduction board first,
      // because no other app has it.
      final homeKey = GlobalKey();
      await tester.pumpWidget(RepaintBoundary(key: homeKey, child: AppRoot(state: state)));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));
      await _shoot(tester, homeKey, 'board$suffix');

      // Lower down the same screen: the fortnight, the progress line and the
      // week she is in.
      await tester.drag(find.byType(ListView).first, const Offset(0, -620));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await _shoot(tester, homeKey, 'home_week$suffix');

      // The diary itself: the history, which is what a diary is for. The blank
      // form above it is a form waiting to be filled, not a screen that says
      // what the app does.
      final logKey = GlobalKey();
      await _pumpPage(tester, state, logKey, LogPage(state: state));
      await tester.drag(find.byType(ListView).first, const Offset(0, -880));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await _shoot(tester, logKey, 'log$suffix');

      // What the fortnight adds up to, in the words the report uses.
      final patternsKey = GlobalKey();
      await _pumpPage(tester, state, patternsKey, PatternsPage(state: state));
      await _shoot(tester, patternsKey, 'patterns$suffix');

      // The plate and the rows under it. The frame is cropped just below the
      // filter chips, which scroll sideways: a frame that showed them would
      // end on a chip sliced in half by the card's edge.
      final foodsKey = GlobalKey();
      await _pumpPage(tester, state, foodsKey, FoodsPage(state: state));
      // Left at the top of the list, so the plate sits whole under the chips.
      await tester.dragFrom(const Offset(195, 520), const Offset(0, -1));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await _shoot(tester, foodsKey, 'foods$suffix');
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();

      // The two-week baseline you can hand to a dietitian.
      final reportKey = GlobalKey();
      await _pumpPage(tester, state, reportKey, ReportPage(state: state));
      await _shoot(tester, reportKey, 'report$suffix');

      // The staged programme.
      final programKey = GlobalKey();
      await _pumpPage(tester, state, programKey, ProgramPage(state: state));
      await _shoot(tester, programKey, 'program$suffix');

      // The guide, not the appointment sheet: the sheet is the Pro upsell
      // screen when nothing is bought, and a frame of a paywall is not art.
      final guideKey = GlobalKey();
      await _pumpPage(tester, state, guideKey, GuidePage(state: state));
      await _shoot(tester, guideKey, 'guide$suffix');

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    }
  }, timeout: const Timeout(Duration(seconds: 240)));
}
