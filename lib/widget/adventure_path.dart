import 'package:flutter/material.dart';

// Each row draws from the centre of its own button to the next one.
class AdventurePath extends CustomPainter {
  final double x;
  final double? nextX;
  final bool done;
  final bool previousDone;
  final int index;

  const AdventurePath({
    required this.x,
    required this.nextX,
    required this.done,
    required this.previousDone,
    required this.index,
  });

  static const radius = 38.0;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint();
    final treeX = x < w / 2 ? w * .87 : w * .13;
    if (w > 280) {
      final tree = Offset(treeX, 68);
      canvas.drawOval(
        Rect.fromCenter(center: tree.translate(0, 29), width: 49, height: 12),
        paint..color = const Color(0x33275E40),
      );
      canvas.drawRect(Rect.fromCenter(center: tree.translate(0, 13),
          width: 9, height: 34), paint..color = const Color(0xFF985630));
      canvas.drawCircle(tree, 24, paint..color = const Color(0xFF198467));
      canvas.drawCircle(tree.translate(-4, -10), 21,
          paint..color = const Color(0xFF40B96C));
      canvas.drawCircle(tree.translate(-10, -17), 9,
          paint..color = const Color(0xFF92DD58));
    }
    // A stretch of river behind the trail.
    if (index == 2) {
      final river = Path()
        ..moveTo(0, h * .76)
        ..quadraticBezierTo(w * .45, h * .46, w, h * .82);
      canvas.drawPath(river, paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 36
        ..color = const Color(0xFF62CDE4));
      canvas.drawPath(river, paint
        ..strokeWidth = 3
        ..color = const Color(0xFFCAFAFF));
    }
    if (index > 0) {
      stroke(canvas, Path()..moveTo(x, 0)..lineTo(x, radius), previousDone);
    }
    final end = nextX;
    if (end == null) return;
    final trail = Path()
      ..moveTo(x, radius)
      ..cubicTo(x, h * .84, end, h * .54, end, h);
    // The next row draws the short vertical segment to its button.
    stroke(canvas, trail, done);
  }

  static void stroke(Canvas canvas, Path path, bool done) {
    final p = Paint()..style = PaintingStyle.stroke;
    canvas.drawPath(path, p
      ..strokeWidth = 34
      ..color = done ? const Color(0xFF18805F) : const Color(0xFFC99A4D));
    canvas.drawPath(path, p
      ..strokeWidth = 26
      ..color = done ? const Color(0xFF76DBB3) : const Color(0xFFFFEDAB));
  }

  @override
  bool shouldRepaint(AdventurePath old) =>
      previousDone != old.previousDone || x != old.x || nextX != old.nextX || done != old.done || index != old.index;
}
