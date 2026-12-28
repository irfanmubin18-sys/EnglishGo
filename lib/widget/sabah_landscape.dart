
import 'package:flutter/material.dart';

class SabahLandscape extends StatelessWidget {
  const SabahLandscape({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _LandscapePainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _LandscapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    // Sky
    paint.color = const Color(0xFF8DE7E2);
    canvas.drawRect(Offset.zero & size, paint);

    // Sun
    paint.color = const Color(0xFFFFD85E);
    canvas.drawCircle(
      Offset(size.width * 0.80, size.height * 0.23),
      29,
      paint,
    );

    // Clouds
    paint.color = Colors.white.withValues(alpha: 0.85);
    _cloud(canvas, size.width * 0.18, size.height * 0.22, paint);
    _cloud(canvas, size.width * 0.68, size.height * 0.12, paint);

    // Mount Kinabalu-inspired silhouette
    final mountain = Path()
      ..moveTo(size.width * 0.13, size.height * 0.78)
      ..lineTo(size.width * 0.44, size.height * 0.19)
      ..lineTo(size.width * 0.52, size.height * 0.33)
      ..lineTo(size.width * 0.59, size.height * 0.23)
      ..lineTo(size.width * 0.90, size.height * 0.78)
      ..close();

    paint.color = const Color(0xFF648C98);
    canvas.drawPath(mountain, paint);

    // Mountain highlights
    final highlight = Path()
      ..moveTo(size.width * 0.44, size.height * 0.19)
      ..lineTo(size.width * 0.34, size.height * 0.41)
      ..lineTo(size.width * 0.44, size.height * 0.36)
      ..lineTo(size.width * 0.51, size.height * 0.46)
      ..lineTo(size.width * 0.52, size.height * 0.33)
      ..close();

    paint.color = const Color(0xFFE7F7F4);
    canvas.drawPath(highlight, paint);

    // Background hills
    paint.color = const Color(0xFF74D97A);
    canvas.drawOval(
      Rect.fromLTWH(
        -50,
        size.height * 0.63,
        size.width * 0.75,
        size.height * 0.65,
      ),
      paint,
    );

    paint.color = const Color(0xFF45BF72);
    canvas.drawOval(
      Rect.fromLTWH(
        size.width * 0.36,
        size.height * 0.65,
        size.width * 0.85,
        size.height * 0.65,
      ),
      paint,
    );

    // Foreground
    paint.color = const Color(0xFF25A963);
    canvas.drawRect(
      Rect.fromLTWH(
        0,
        size.height * 0.87,
        size.width,
        size.height * 0.13,
      ),
      paint,
    );

    // Trees
    _tree(canvas, size.width * 0.10, size.height * 0.80);
    _tree(canvas, size.width * 0.88, size.height * 0.79);
  }

  void _cloud(Canvas canvas, double x, double y, Paint paint) {
    canvas.drawCircle(Offset(x, y), 13, paint);
    canvas.drawCircle(Offset(x + 15, y - 6), 17, paint);
    canvas.drawCircle(Offset(x + 32, y), 13, paint);
  }

  void _tree(Canvas canvas, double x, double y) {
    final paint = Paint()..color = const Color(0xFF98623E);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x - 4, y, 8, 35),
        const Radius.circular(3),
      ),
      paint,
    );

    paint.color = const Color(0xFF168A55);
    canvas.drawCircle(Offset(x, y - 7), 20, paint);
    canvas.drawCircle(Offset(x - 12, y), 14, paint);
    canvas.drawCircle(Offset(x + 12, y), 14, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
