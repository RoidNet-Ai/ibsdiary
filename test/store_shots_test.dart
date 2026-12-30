// Store-art captures: real widget tree, seeded diary, 10 screens x 2
// languages x 3 surfaces (Apple phone, iPad, Play phone).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:clock/clock.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ibsdiary/core/state/app_state.dart';
import 'package:ibsdiary/core/theme/app_theme.dart';
import 'package:ibsdiary/data/app_spec.dart';
import 'package:ibsdiary/features/foods/foods_page.dart';
import 'package:ibsdiary/features/guide/guide_page.dart';
import 'package:ibsdiary/features/home/home_page.dart';
import 'package:ibsdiary/features/log/log_page.dart';
import 'package:ibsdiary/features/patterns/patterns_page.dart';
import 'package:ibsdiary/features/program/program_page.dart';
import 'package:ibsdiary/features/report/report_page.dart';
import 'package:ibsdiary/features/trends/trends_page.dart';

String captureDir() {
  var d = Directory.current;
  for (var i = 0; i < 4; i++) {
    if (Directory('${d.path}/store').existsSync()) {
      return '${d.path}/store/captures';
    }
    d = d.parent;
  }
  return 'store/captures';
}

Future<void> _loadFonts() async {
  final noto = FontLoader('Noto Sans')
    ..addFont(rootBundle.load('assets/fonts/noto/NotoSans-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/noto/NotoSans-Bold.ttf'));
  await noto.load();
  final almarai = FontLoader('Almarai')
    ..addFont(rootBundle.load('assets/fonts/almarai/Almarai-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/almarai/Almarai-Bold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/almarai/Almarai-ExtraBold.ttf'));
  await almarai.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}

Future<void> _shoot(WidgetTester tester, GlobalKey key, String name,
    {double ratio = 3.0}) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: ratio);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    // Only the screenshots workflow may overwrite committed captures;
    // a plain flutter test must never rewrite shipping art.
    if (const bool.fromEnvironment('CAPTURE_MODE')) {
      File('${captureDir()}/$name.png')
          .writeAsBytesSync(bytes!.buffer.asUint8List());
    }
    image.dispose();
  });
}

Future<AppState> _seeded(bool arabic) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'example_cleared': true,
    if (arabic) 'locale': 'ar',
  });
  final state = AppState();
  await state.load();
  const pain = [7, 4, 6, 8, 3, 5, 7, 4, 6, 3, 8, 5, 4, 6];
  const foodsEn = [
    'Onion', 'Rice', 'Milk', 'Onion', 'Oats', 'Eggs', 'Milk',
    'Rice', 'Onion', 'Oats', 'Garlic', 'Rice', 'Eggs', 'Milk',
  ];
  const foodsAr = [
    'بصل', 'رز', 'حليب', 'بصل', 'شوفان', 'بيض', 'حليب',
    'رز', 'بصل', 'شوفان', 'ثوم', 'رز', 'بيض', 'حليب',
  ];
  final today = DateTime(2026, 12, 30);
  for (var i = 0; i < 14; i++) {
    await state.addEntry(LogEntry(
      date: today.subtract(Duration(days: i)),
      values: {
        'pain': pain[i],
        'bloating': pain[i] > 5 ? pain[i] + 1 : pain[i] + 2,
        'stool': '${3 + (i % 4)}',
        'trigger': arabic ? foodsAr[i] : foodsEn[i],
        'sleep': 4 + (i % 5),
        'water': 5 + (i % 4),
        'stress': 3 + (i % 6),
      },
    ));
  }
  await state.setFlag('log_explained', '1');
  await state.setFlag('fodmap_Fructans', 'testing');
  await state.setFlag('fodmap_Lactose', 'tolerated');
  await state.setDateFlag(
      'programme_start', today.subtract(const Duration(days: 21)));
  return state;
}

void main() {
  debugDisableShadows = false;
  setUpAll(() async {
    Directory(captureDir()).createSync(recursive: true);
    await _loadFonts();
  });
  final shotAt = DateTime(2026, 12, 30, 7);
  const layouts = [
    (suffix: '', size: Size(1170, 2532), ratio: 3.0),
    (suffix: '_tablet', size: Size(2064, 2752), ratio: 2.0),
    (suffix: '_play', size: Size(1080, 1920), ratio: 3.0),
  ];
  for (final layout in layouts) {
    for (final arabic in [false, true]) {
      final suffix = (arabic ? '_ar' : '') + layout.suffix;
      testWidgets('capture set $suffix',
          (tester) => withClock(Clock.fixed(shotAt), () async {
                debugDisableShadows = false;
                addTearDown(() => debugDisableShadows = true);
                final state = await _seeded(arabic);
                tester.view.physicalSize = layout.size;
                tester.view.devicePixelRatio = layout.ratio;
                addTearDown(tester.view.reset);
                final screens = <String, Widget>{
                  'home': HomePage(state: state, onOpenTab: (_) {}),
                  'wizard': LogWizardPage(state: state),
                  'log': LogPage(state: state),
                  'patterns': PatternsPage(state: state),
                  'trends': TrendsPage(state: state),
                  'foods': FoodsPage(state: state),
                  'program': ProgramPage(state: state),
                  'guide': GuidePage(state: state),
                  'report': ReportPage(state: state),
                  'section': SectionPage(
                      section: spec.sections.first, state: state),
                };
                for (final entry in screens.entries) {
                  final key = GlobalKey();
                  await tester.pumpWidget(RepaintBoundary(
                    key: key,
                    child: MaterialApp(
                      debugShowCheckedModeBanner: false,
                      theme: buildTheme(spec),
                      locale: Locale(arabic ? 'ar' : 'en'),
                      supportedLocales: const [Locale('en'), Locale('ar')],
                      localizationsDelegates:
                          GlobalMaterialLocalizations.delegates,
                      builder: (context, child) => Directionality(
                        textDirection:
                            arabic ? TextDirection.rtl : TextDirection.ltr,
                        child: child ?? const SizedBox.shrink(),
                      ),
                      home: entry.value,
                    ),
                  ));
                  await tester.pump(const Duration(milliseconds: 350));
                  await tester.pump(const Duration(milliseconds: 350));
                  await _shoot(tester, key, '${entry.key}$suffix',
                      ratio: layout.ratio);
                }
              }));
    }
  }
}
