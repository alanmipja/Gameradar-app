import 'package:flutter/material.dart';

import 'app_theme.dart';

class GameRadarBackground extends StatelessWidget {
  const GameRadarBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFF7FAFE), AppColors.page],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        const Positioned.fill(child: CustomPaint(painter: _RadarPainter())),
        child,
      ],
    );
  }
}

class _RadarPainter extends CustomPainter {
  const _RadarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColors.navy.withValues(alpha: 0.025)
      ..strokeWidth = 0.7;
    for (var x = 28.0; x < size.width; x += 44) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (var y = 28.0; y < size.height; y += 44) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final center = Offset(size.width * 0.96, size.height * 0.76);
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.cyan.withValues(alpha: 0.10),
          AppColors.cyan.withValues(alpha: 0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: 210));
    canvas.drawCircle(center, 210, glowPaint);

    final ringPaint = Paint()
      ..color = AppColors.cyanDark.withValues(alpha: 0.075)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (final radius in [54.0, 100.0, 146.0, 192.0]) {
      canvas.drawCircle(center, radius, ringPaint);
    }
    canvas.drawLine(
      center,
      center + const Offset(-152, -88),
      ringPaint..color = AppColors.cyanDark.withValues(alpha: 0.045),
    );
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) => false;
}
