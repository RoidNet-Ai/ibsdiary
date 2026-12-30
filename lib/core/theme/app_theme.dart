import 'package:material_ui/material_ui.dart';

import '../../spec.dart';

/// The one theme every app in the fleet builds from.
///
/// No style here is a bare `TextStyle(...)`: a style built from nothing has no
/// font family and no fallback chain, so a device whose default font cannot
/// draw Arabic shows empty boxes where the labels should be. Each style is
/// derived from the base text theme, which keeps the platform's own family and
/// adds named Arabic families to the fallback chain.
ThemeData buildTheme(AppSpec spec) {
  final scheme = ColorScheme.fromSeed(
    seedColor: spec.seedColor,
    brightness: Brightness.light,
  );
  // The family the app bundles, not the platform default: a store capture drawn
  // in the test renderer's fallback face is a frame of boxes, and the bundled
  // face is what the app draws on every device anyway. Almarai leads the Arabic
  // fallback because it is the one Arabic face this app actually bundles - Noto
  // Sans Arabic is not in pubspec, so in a test it resolves to nothing and every
  // Arabic glyph came out as a box.
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: 'Noto Sans',
  );
  final text = base.textTheme
      .copyWith(
        headlineMedium: base.textTheme.headlineMedium?.copyWith(
          fontSize: 30,
          fontWeight: FontWeight.w900,
          height: 1.25,
        ),
        headlineSmall: base.textTheme.headlineSmall?.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          height: 1.3,
        ),
        titleLarge: base.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        titleMedium: base.textTheme.titleMedium?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
        bodyLarge: base.textTheme.bodyLarge?.copyWith(fontSize: 17, height: 1.45),
        bodyMedium: base.textTheme.bodyMedium?.copyWith(fontSize: 15.5, height: 1.45),
      )
      .apply(fontFamilyFallback: const ['Almarai', 'Noto Sans Arabic', 'Noto Naskh Arabic']);

  return base.copyWith(
    scaffoldBackgroundColor: const Color(0xFFFFF7EC),
    textTheme: text,
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        // Derived, not built: the button label keeps the same family and the
        // same Arabic fallback as the rest of the screen.
        textStyle: text.labelLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );
}
