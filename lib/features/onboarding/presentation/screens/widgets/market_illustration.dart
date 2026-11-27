import 'dart:math' as math;

import 'package:flutter/material.dart';

class MarketIllustration extends StatelessWidget {
  const MarketIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _MarketIllustrationPainter(),
      child: const SizedBox.expand(),
    );
  }
}

class _MarketIllustrationPainter extends CustomPainter {
  const _MarketIllustrationPainter();

  static const Color green = Color(0xFF16834A);

  static const List<Color> awningColors = [
    Color(0xFFF3BD36),
    Color(0xFFE66B43),
    Color(0xFF398EBA),
    Color(0xFF59A66A),
    Color(0xFFE7A83A),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    const designWidth = 360.0;
    const designHeight = 220.0;

    final scale = math.min(
      size.width / designWidth,
      size.height / designHeight,
    );

    canvas.save();
    canvas.translate(
      (size.width - designWidth * scale) / 2,
      (size.height - designHeight * scale) / 2,
    );
    canvas.scale(scale);

    // Ground shadow
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(180, 190), width: 315, height: 22),
      Paint()..color = const Color(0xFFE8EEE8),
    );

    _drawStall(canvas, 12);
    _drawStall(canvas, 126);
    _drawStall(canvas, 240);

    // Produce baskets
    _drawBasket(canvas, 52, 157);
    _drawBasket(canvas, 147, 157);
    _drawBasket(canvas, 247, 157);

    // Colorful fruits and vegetables
    _drawProduce(canvas, 80, 165, [
      const Color(0xFFE94D43),
      const Color(0xFFFFB52E),
      const Color(0xFF5CA64D),
      const Color(0xFFF2CF3A),
    ]);

    _drawProduce(canvas, 180, 163, [
      const Color(0xFF5AA34D),
      const Color(0xFFEB4D43),
      const Color(0xFFF0B935),
      const Color(0xFFFF873F),
    ]);

    _drawProduce(canvas, 282, 165, [
      const Color(0xFFFF873F),
      const Color(0xFF5A9D47),
      const Color(0xFFE94D43),
      const Color(0xFFF2C63B),
    ]);

    canvas.restore();
  }

  void _drawStall(Canvas canvas, double x) {
    // Stall body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x + 13, 63, 84, 87),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFFFF5E7),
    );

    // Roof shape
    final roof = Path()
      ..moveTo(x + 3, 66)
      ..lineTo(x + 20, 27)
      ..lineTo(x + 88, 27)
      ..lineTo(x + 105, 66)
      ..close();

    canvas.save();
    canvas.clipPath(roof);

    for (int i = 0; i < 9; i++) {
      canvas.drawRect(
        Rect.fromLTWH(x + 2 + i * 13, 25, 14, 45),
        Paint()..color = awningColors[i % awningColors.length],
      );
    }

    canvas.restore();

    // Roof outline
    canvas.drawPath(
      roof,
      Paint()
        ..color = green
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // Awning scallops
    for (int i = 0; i < 8; i++) {
      canvas.drawCircle(
        Offset(x + 9 + i * 13, 66),
        5,
        Paint()..color = awningColors[i % awningColors.length],
      );
    }

    // Stall supports
    final supportPaint = Paint()
      ..color = const Color(0xFFB77A40)
      ..strokeWidth = 3;

    canvas.drawLine(Offset(x + 18, 70), Offset(x + 18, 147), supportPaint);

    canvas.drawLine(Offset(x + 92, 70), Offset(x + 92, 147), supportPaint);

    // Counter
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(x + 10, 119, 90, 19),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFB77A40),
    );

    canvas.drawLine(Offset(x + 14, 138), Offset(x + 14, 153), supportPaint);

    canvas.drawLine(Offset(x + 96, 138), Offset(x + 96, 153), supportPaint);
  }

  void _drawBasket(Canvas canvas, double x, double y) {
    final basket = Path()
      ..moveTo(x, y)
      ..lineTo(x + 44, y)
      ..lineTo(x + 37, y + 24)
      ..lineTo(x + 7, y + 24)
      ..close();

    canvas.drawPath(basket, Paint()..color = const Color(0xFFD49A50));

    canvas.drawLine(
      Offset(x + 4, y + 8),
      Offset(x + 40, y + 8),
      Paint()
        ..color = const Color(0xFF96602E)
        ..strokeWidth = 2,
    );
  }

  void _drawProduce(Canvas canvas, double x, double y, List<Color> colors) {
    final positions = [
      Offset(x - 19, y),
      Offset(x - 6, y - 12),
      Offset(x + 8, y - 5),
      Offset(x + 19, y + 1),
      Offset(x - 5, y + 7),
    ];

    for (int i = 0; i < positions.length; i++) {
      canvas.drawCircle(
        positions[i],
        i.isEven ? 9 : 10,
        Paint()..color = colors[i % colors.length],
      );
    }

    // Green leaves
    final leaf = Path()
      ..moveTo(x - 5, y - 18)
      ..quadraticBezierTo(x - 1, y - 32, x + 12, y - 25)
      ..quadraticBezierTo(x + 8, y - 15, x - 5, y - 18)
      ..close();

    canvas.drawPath(leaf, Paint()..color = const Color(0xFF438C43));
  }

  @override
  bool shouldRepaint(covariant _MarketIllustrationPainter oldDelegate) {
    return false;
  }
}
