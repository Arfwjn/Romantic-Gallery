import 'package:flutter/material.dart';
import 'dart:math' as math;

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: RomanticBackgroundPainter(_controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class RomanticBackgroundPainter extends CustomPainter {
  final double animationValue;

  RomanticBackgroundPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    // Base gradient
    final gradientPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFFF8F0),
          Color(0xFFFFE8D8),
          Color(0xFFFFD4B8),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      gradientPaint,
    );

    // Animated floating hearts
    _drawFloatingHearts(canvas, size);

    // Soft sparkles
    _drawSparkles(canvas, size);
  }

  void _drawFloatingHearts(Canvas canvas, Size size) {
    final heartPaint = Paint()
      ..color = const Color(0xFFFFB5C2).withOpacity(0.1)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 8; i++) {
      final offset = (animationValue + i * 0.125) % 1.0;
      final x = size.width * (0.1 + (i * 0.15) % 1.0);
      final y = size.height * offset;
      final scale = 0.3 + (math.sin(animationValue * 2 * math.pi + i) * 0.2);

      canvas.save();
      canvas.translate(x, y);
      canvas.scale(scale);
      _drawHeart(canvas, heartPaint);
      canvas.restore();
    }
  }

  void _drawHeart(Canvas canvas, Paint paint) {
    final path = Path();
    const size = 20.0;

    path.moveTo(0, size * 0.3);

    path.cubicTo(
      -size * 0.5,
      -size * 0.2,
      -size * 0.5,
      size * 0.3,
      0,
      size * 0.8,
    );

    path.cubicTo(
      size * 0.5,
      size * 0.3,
      size * 0.5,
      -size * 0.2,
      0,
      size * 0.3,
    );

    canvas.drawPath(path, paint);
  }

  void _drawSparkles(Canvas canvas, Size size) {
    final sparklePaint = Paint()
      ..color = const Color(0xFFFFD7A8).withOpacity(0.2)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 15; i++) {
      final angle = animationValue * 2 * math.pi + i * 0.4;
      final radius = 100 + i * 30;
      final x = size.width * 0.5 + math.cos(angle) * radius;
      final y = size.height * 0.3 + math.sin(angle) * radius * 0.5;
      final sparkleSize = 2 + (math.sin(animationValue * 4 * math.pi + i) * 1);

      canvas.drawCircle(
        Offset(x, y),
        sparkleSize,
        sparklePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant RomanticBackgroundPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
