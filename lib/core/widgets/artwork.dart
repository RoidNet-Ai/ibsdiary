import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// The app's own colours. Deep teal for the gut, coral for food, amber
/// and violet for the FODMAP groups, on a warm cream ground. Distinct
/// from every sibling app on purpose.
class GutColors {
  GutColors._();
  static const teal = Color(0xFF0E7C66);
  static const deepTeal = Color(0xFF0A5C4D);
  static const coral = Color(0xFFFF7A59);
  static const amber = Color(0xFFF2A93B);
  static const violet = Color(0xFF7C5CBF);
  static const sky = Color(0xFF3E8FB0);
  static const rose = Color(0xFFD95D7B);
  static const cream = Color(0xFFFFF7EC);
  static const ink = Color(0xFF17352E);

  static const groupPalette = <Color>[
    teal,
    coral,
    amber,
    violet,
    sky,
    rose,
  ];

  static Color forIndex(int i) => groupPalette[i % groupPalette.length];

  /// Pain/bloating scale colour: calm green to strong red.
  static Color scale(int value, int max) {
    final t = max == 0 ? 0.0 : (value / max).clamp(0.0, 1.0);
    if (t < 0.34) return Color.lerp(teal, amber, t / 0.34)!;
    return Color.lerp(amber, const Color(0xFFD64541), (t - 0.34) / 0.66)!;
  }
}

/// Programmatic hero art: an open diary page, a friendly gut swirl and
/// an apple. Drawn in code so it is crisp at every size and carries no
/// stock-photo look.
class GutDiaryArt extends StatelessWidget {
  const GutDiaryArt({super.key, this.height = 170});
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(painter: _GutDiaryPainter()),
    );
  }
}

class _GutDiaryPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;

    // Soft colour blobs behind everything.
    void blob(Offset c, double r, Color color) {
      canvas.drawCircle(c, r, Paint()..color = color.withValues(alpha: 0.16));
    }

    blob(Offset(cx - w * 0.30, cy - h * 0.18), h * 0.34, GutColors.coral);
    blob(Offset(cx + w * 0.32, cy + h * 0.10), h * 0.38, GutColors.teal);
    blob(Offset(cx + w * 0.05, cy - h * 0.34), h * 0.22, GutColors.amber);

    // Open diary: two rounded pages.
    final pageW = math.min(w * 0.34, 150.0);
    final pageH = h * 0.78;
    final top = cy - pageH / 2;
    final pagePaint = Paint()..color = Colors.white;
    final edgePaint = Paint()
      ..color = GutColors.teal.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (final side in [-1, 1]) {
      final rect = RRect.fromRectAndCorners(
        Rect.fromLTWH(
            side < 0 ? cx - pageW : cx, top, pageW, pageH),
        topLeft: Radius.circular(side < 0 ? 18 : 4),
        bottomLeft: Radius.circular(side < 0 ? 18 : 4),
        topRight: Radius.circular(side < 0 ? 4 : 18),
        bottomRight: Radius.circular(side < 0 ? 4 : 18),
      );
      canvas.drawRRect(rect, pagePaint);
      canvas.drawRRect(rect, edgePaint);
    }
    // Diary lines.
    final linePaint = Paint()
      ..color = GutColors.sky.withValues(alpha: 0.45)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 4; i++) {
      final y = top + pageH * (0.22 + i * 0.18);
      canvas.drawLine(Offset(cx - pageW * 0.82, y),
          Offset(cx - pageW * 0.18, y), linePaint);
      canvas.drawLine(Offset(cx + pageW * 0.18, y),
          Offset(cx + pageW * 0.82, y), linePaint);
    }
    // Spine.
    canvas.drawLine(
        Offset(cx, top + 6),
        Offset(cx, top + pageH - 6),
        Paint()
          ..color = GutColors.teal.withValues(alpha: 0.5)
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round);

    // Gut swirl over the diary centre.
    final gutPaint = Paint()
      ..color = GutColors.coral
      ..style = PaintingStyle.stroke
      ..strokeWidth = h * 0.085
      ..strokeCap = StrokeCap.round;
    final gutRect = Rect.fromCenter(
        center: Offset(cx, cy - h * 0.02),
        width: h * 0.52,
        height: h * 0.52);
    canvas.drawArc(gutRect, math.pi * 0.15, math.pi * 1.55, false, gutPaint);
    final innerRect = Rect.fromCenter(
        center: Offset(cx, cy - h * 0.02),
        width: h * 0.28,
        height: h * 0.28);
    canvas.drawArc(
        innerRect,
        math.pi * 1.1,
        math.pi * 1.4,
        false,
        Paint()
          ..color = GutColors.amber
          ..style = PaintingStyle.stroke
          ..strokeWidth = h * 0.07
          ..strokeCap = StrokeCap.round);

    // Apple at the lower corner of the diary.
    final appleC = Offset(cx + pageW * 0.92, top + pageH * 0.92);
    final appleR = h * 0.13;
    canvas.drawCircle(
        appleC + Offset(-appleR * 0.45, 0), appleR, Paint()..color = GutColors.rose);
    canvas.drawCircle(
        appleC + Offset(appleR * 0.45, 0), appleR, Paint()..color = GutColors.rose);
    canvas.drawLine(
        appleC + Offset(0, -appleR * 0.8),
        appleC + Offset(appleR * 0.25, -appleR * 1.5),
        Paint()
          ..color = const Color(0xFF7A4A21)
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round);
    final leaf = Path()
      ..moveTo(appleC.dx + appleR * 0.2, appleC.dy - appleR * 1.35)
      ..quadraticBezierTo(appleC.dx + appleR * 1.3,
          appleC.dy - appleR * 1.9, appleC.dx + appleR * 1.5,
          appleC.dy - appleR * 0.9)
      ..quadraticBezierTo(appleC.dx + appleR * 0.7,
          appleC.dy - appleR * 0.75, appleC.dx + appleR * 0.2,
          appleC.dy - appleR * 1.35)
      ..close();
    canvas.drawPath(leaf, Paint()..color = GutColors.teal);

    // Sparkles.
    void sparkle(Offset c, double r, Color color) {
      final p = Path()
        ..moveTo(c.dx, c.dy - r)
        ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
        ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
        ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
        ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r)
        ..close();
      canvas.drawPath(p, Paint()..color = color);
    }

    sparkle(Offset(cx - pageW * 1.25, top + pageH * 0.18), 10, GutColors.amber);
    sparkle(Offset(cx + pageW * 1.3, top + pageH * 0.30), 8, GutColors.violet);
    sparkle(Offset(cx - pageW * 1.15, top + pageH * 0.78), 7, GutColors.sky);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// A Bristol stool shape, drawn simply: type 1 hard lumps through to
/// type 7 watery. Friendly shapes, no photos.
class BristolShape extends StatelessWidget {
  const BristolShape({super.key, required this.type, this.size = 54});
  final int type;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.72,
      child: CustomPaint(painter: _BristolPainter(type)),
    );
  }
}

class _BristolPainter extends CustomPainter {
  _BristolPainter(this.type);
  final int type;

  @override
  void paint(Canvas canvas, Size size) {
    const brown = Color(0xFF9A6A3B);
    const light = Color(0xFFC08A4E);
    final paint = Paint()..color = brown;
    final w = size.width;
    final h = size.height;
    switch (type) {
      case 1:
        for (final (dx, dy, r) in [
          (0.28, 0.55, 0.20),
          (0.52, 0.38, 0.23),
          (0.74, 0.58, 0.19),
        ]) {
          canvas.drawCircle(Offset(w * dx, h * dy), w * r, paint);
        }
      case 2:
        final rect = RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.12, h * 0.28, w * 0.76, h * 0.48),
            Radius.circular(h * 0.24));
        canvas.drawRRect(rect, paint);
        for (final dx in [0.3, 0.5, 0.7]) {
          canvas.drawCircle(
              Offset(w * dx, h * 0.30), w * 0.10, Paint()..color = light);
        }
      case 3:
        final rect = RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.10, h * 0.30, w * 0.80, h * 0.44),
            Radius.circular(h * 0.22));
        canvas.drawRRect(rect, paint);
        final crack = Paint()
          ..color = Colors.white.withValues(alpha: 0.75)
          ..strokeWidth = 2.4
          ..strokeCap = StrokeCap.round;
        for (final dx in [0.32, 0.52, 0.70]) {
          canvas.drawLine(Offset(w * dx, h * 0.38),
              Offset(w * (dx + 0.05), h * 0.66), crack);
        }
      case 4:
        final path = Path()
          ..moveTo(w * 0.08, h * 0.62)
          ..quadraticBezierTo(w * 0.38, h * 0.18, w * 0.62, h * 0.46)
          ..quadraticBezierTo(w * 0.80, h * 0.66, w * 0.94, h * 0.44);
        canvas.drawPath(
            path,
            Paint()
              ..color = brown
              ..style = PaintingStyle.stroke
              ..strokeWidth = h * 0.34
              ..strokeCap = StrokeCap.round);
      case 5:
        for (final (dx, dy) in [(0.26, 0.52), (0.52, 0.44), (0.78, 0.54)]) {
          canvas.drawOval(
              Rect.fromCenter(
                  center: Offset(w * dx, h * dy),
                  width: w * 0.30,
                  height: h * 0.42),
              paint);
        }
      case 6:
        final path = Path()
          ..moveTo(w * 0.10, h * 0.72)
          ..quadraticBezierTo(w * 0.22, h * 0.30, w * 0.40, h * 0.48)
          ..quadraticBezierTo(w * 0.55, h * 0.22, w * 0.72, h * 0.46)
          ..quadraticBezierTo(w * 0.88, h * 0.34, w * 0.92, h * 0.72)
          ..close();
        canvas.drawPath(path, Paint()..color = light);
      default:
        canvas.drawOval(
            Rect.fromLTWH(w * 0.08, h * 0.42, w * 0.84, h * 0.40),
            Paint()..color = light.withValues(alpha: 0.75));
        canvas.drawOval(
            Rect.fromLTWH(w * 0.24, h * 0.30, w * 0.52, h * 0.30),
            Paint()..color = light.withValues(alpha: 0.5));
    }
  }

  @override
  bool shouldRepaint(covariant _BristolPainter old) => old.type != type;
}

/// A wavy coloured band used at the top of the home and paywall.
class WaveBand extends StatelessWidget {
  const WaveBand({super.key, this.height = 26, this.color = GutColors.teal});
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(painter: _WavePainter(color)),
    );
  }
}

class _WavePainter extends CustomPainter {
  _WavePainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..moveTo(0, size.height * 0.55);
    for (var x = 0.0; x <= size.width; x += 8) {
      final y = size.height * 0.55 +
          math.sin(x / size.width * math.pi * 4) * size.height * 0.32;
      path.lineTo(x, y);
    }
    path
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color.withValues(alpha: 0.18));
  }

  @override
  bool shouldRepaint(covariant _WavePainter old) => old.color != color;
}

/// Big friendly face for a 0-10 scale answer.
IconData faceForScale(int value, int max) {
  final t = max == 0 ? 0.0 : value / max;
  if (t <= 0.1) return Icons.sentiment_very_satisfied;
  if (t <= 0.35) return Icons.sentiment_satisfied;
  if (t <= 0.6) return Icons.sentiment_neutral;
  if (t <= 0.85) return Icons.sentiment_dissatisfied;
  return Icons.sentiment_very_dissatisfied;
}
