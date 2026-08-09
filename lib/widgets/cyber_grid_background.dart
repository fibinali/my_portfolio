import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// A subtle animated tech-grid backdrop: a slowly drifting grid of faint
/// lines plus a soft scanning glow line, matching the "hologram UI" look
/// of the character illustration. Sits behind the hero content.
class CyberGridBackground extends StatefulWidget {
  const CyberGridBackground({super.key});

  @override
  State<CyberGridBackground> createState() => _CyberGridBackgroundState();
}

class _CyberGridBackgroundState extends State<CyberGridBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 12))
        ..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => CustomPaint(
            painter: _CyberGridPainter(progress: _c.value),
          ),
        ),
      ),
    );
  }
}

class _CyberGridPainter extends CustomPainter {
  final double progress;
  _CyberGridPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 46.0;
    final linePaint = Paint()
      ..color = AppColors.primary.withOpacity(0.05)
      ..strokeWidth = 1;

    final driftY = (progress * spacing) % spacing;

    for (double y = -spacing + driftY; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }

    // Soft horizontal scan glow that sweeps top to bottom.
    final scanY = size.height * progress;
    final scanRect = Rect.fromLTWH(0, scanY - 60, size.width, 120);
    final scanPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.primary.withOpacity(0.0),
          AppColors.primary.withOpacity(0.06),
          AppColors.primary.withOpacity(0.0),
        ],
      ).createShader(scanRect);
    canvas.drawRect(scanRect, scanPaint);
  }

  @override
  bool shouldRepaint(covariant _CyberGridPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
