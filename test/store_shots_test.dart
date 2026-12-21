// Store-art captures, not regression goldens.
//
// These frames feed store/screenshots/tools/render.py. Every frame is the app's
// own widget tree drawn at phone size and written straight to PNG: no painted
// screens, nothing compared by the suite.
//
//   flutter test test/store_shots_test.dart
//
// The home screen draws a labelled example while nothing is logged, so the
// first set shows the screen working rather than an empty box.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ibsdiary/app.dart';
import 'package:ibsdiary/core/state/app_state.dart';

/// Where the frames go, found from wherever the test runner starts: the first
/// ancestor that holds a store/ directory. Keeps the captures out of test/.
String captureDir() {
  var d = Directory.current;
  for (var i = 0; i < 4; i++) {
    if (Directory('${d.path}/store').existsSync()) return '${d.path}/store/captures';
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

void main() {
  // The test renderer draws shadows as solid shapes by default, which turns a
  // soft button shadow into a black ring. Draw the real shadow.
  debugDisableShadows = false;

  setUpAll(() async {
    Directory(captureDir()).createSync(recursive: true);
    await _loadFonts();
  });

  for (final arabic in [false, true]) {
    final suffix = arabic ? '_ar' : '';

    testWidgets('capture ${arabic ? 'ar' : 'en'} home', (tester) async {
      debugDisableShadows = false;
      addTearDown(() => debugDisableShadows = true);
      SharedPreferences.setMockInitialValues({
        'onboarded': true,
        if (arabic) 'locale': 'ar',
      });
      final state = AppState();
      await state.load();
      // Taller than a phone: the lists have room to end above the floating
      // button, and the card bleeds off the bottom of the frame anyway.
      tester.view.physicalSize = const Size(1170, 2900);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.reset);

      final key = GlobalKey();
      await tester.pumpWidget(RepaintBoundary(key: key, child: AppRoot(state: state)));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      await _shoot(tester, key, 'home$suffix');

      // A frame of home repeats the app's own name under a header that already
      // prints it, so the set needs an inner screen. Patterns is the one that
      // carries the app's promise without restating its name.
      final patterns = arabic ? 'الأنماط' : 'Patterns';
      final tile = find.text(patterns);
      // The tile sits below the fold on a phone, so scroll to it rather than
      // hoping it is on screen.
      if (tile.evaluate().isEmpty) {
        await tester.scrollUntilVisible(tile, 240,
            scrollable: find.byType(Scrollable).first, maxScrolls: 20);
      }
      if (tile.evaluate().isNotEmpty) {
        await tester.tap(tile.first);
        await tester.pump(const Duration(milliseconds: 400));
        await tester.pump(const Duration(milliseconds: 400));
        await _shoot(tester, key, 'patterns$suffix');

        // Two more screens so the Play set clears the two-frame minimum. Both are
        // reached without guessing a translated label: the settings gear is an
        // icon, and the second shot is the same home screen scrolled to the tiles
        // that sit below the fold. A run that cannot reach them fails rather than
        // writing a smaller set and calling it done.
        if (find.byType(BackButton).evaluate().isNotEmpty) {
          await tester.pageBack();
          await tester.pump(const Duration(milliseconds: 300));
        }
        final gear = find.byIcon(Icons.settings);
        if (gear.evaluate().isEmpty) {
          fail('capture target not found: the settings gear');
        }
        await tester.tap(gear.first);
        await tester.pump(const Duration(milliseconds: 400));
        await tester.pump(const Duration(milliseconds: 400));
        await _shoot(tester, key, 'settings$suffix');

        if (find.byType(BackButton).evaluate().isNotEmpty) {
          await tester.pageBack();
          await tester.pump(const Duration(milliseconds: 300));
        }
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -620));
        await tester.pump(const Duration(milliseconds: 400));
        await tester.pump(const Duration(milliseconds: 400));
        await _shoot(tester, key, 'tiles$suffix');
      }
    });
  }
}
