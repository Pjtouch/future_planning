import 'package:flutter/material.dart';
import 'package:future_planning/core/theme/app_colors.dart';

class HatchBackground extends StatelessWidget {
  const HatchBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.gradientAuth),
      child: CustomPaint(
        painter: _HatchPainter(),
        child: child,
      ),
    );
  }
}

class _HatchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.royalBlueLight.withValues(alpha: 0.08)
      ..strokeWidth = 1.2;

    const spacing = 18.0;

    for (var x = -size.height; x < size.width + size.height; x += spacing) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x + size.height, size.height),
        paint,
      );
    }

    for (var x = 0.0; x < size.width + size.height; x += spacing) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x - size.height, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
