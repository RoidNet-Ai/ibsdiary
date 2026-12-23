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
import 'package:clock/clock.dart';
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

Future<void> _shoot(WidgetTester tester, GlobalKey key, String name,
    {double ratio = 3.0}) async {
  final path = '${captureDir()}/$name.png';
  // Always write. This used to return early when the file existed, which meant a
  // capture run re-shot nothing: the set could not go stale because it could not
  // be refreshed, and a green run said the app still looked like last month.
  final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: ratio);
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

  // Two canvases. The iPad frame needs a capture laid out at tablet width: a phone
  /// The instant every frame is drawn at - a literal, not today at 07:00.
  ///
  /// The patterns screen renders a last-N-days axis from the clock, so its
  /// capture asserts the day it was shot: a run on 23 December moved the day
  /// column from 22 to 23 and changed four captures with no commit to blame.
  /// Pinned to the day the committed set was shot on, and refreshed at each
  /// deliberate re-shoot so the art does not accumulate age.
  final DateTime kShotAt = DateTime(2026, 12, 22, 7, 0);

  // capture scaled up is a different composition, not a bigger one.
  // Three surfaces, because a store frame shows the app as that store's phone
  // lays it out. The Play frames were composed from the Apple captures, which is
  // a 6.7-inch layout squeezed into 9:16 - a screen a Play buyer never sees. The
  // Play surface is 360x640 logical at 3x, which is 1080x1920.
  const layouts = [
    (suffix: '', size: Size(1170, 2900), ratio: 3.0),
    (suffix: '_tablet', size: Size(2064, 2752), ratio: 2.0),
    (suffix: '_play', size: Size(1080, 1920), ratio: 3.0),
  ];
  for (final layout in layouts) {
  for (final arabic in [false, true]) {
    final suffix = (arabic ? '_ar' : '') + layout.suffix;

    testWidgets('capture ${arabic ? 'ar' : 'en'} home',
        (tester) => withClock(Clock.fixed(kShotAt), () async {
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
      tester.view.physicalSize = layout.size;
      tester.view.devicePixelRatio = layout.ratio;
      addTearDown(tester.view.reset);

      final key = GlobalKey();
      await tester.pumpWidget(RepaintBoundary(key: key, child: AppRoot(state: state)));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      await _shoot(tester, key, 'home$suffix', ratio: layout.ratio);

      // A second frame of home, scrolled to the tiles that sit below the fold: no
      // navigation, so nothing depends on a back button or a translated label.
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -620));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));
      await _shoot(tester, key, 'tiles$suffix', ratio: layout.ratio);

      // The patterns screen carries the app's promise without repeating its name.
      final patterns = arabic ? 'الأنماط' : 'Patterns';
      final tile = find.text(patterns);
      if (tile.evaluate().isEmpty) {
        await tester.scrollUntilVisible(tile, 240,
            scrollable: find.byType(Scrollable).first, maxScrolls: 20);
      }
      if (tile.evaluate().isEmpty) {
        fail('capture target not found: $patterns');
      }
      await tester.tap(tile.first);
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));
      await _shoot(tester, key, 'patterns$suffix', ratio: layout.ratio);
        }));
  }
  }
}
