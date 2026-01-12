import 'package:flutter/material.dart';
import '../core/constants/side_colors.dart';

/// SIDE App Logo Widget
class SideLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final Color? color;

  const SideLogo({
    super.key,
    this.size = 60,
    this.showText = true,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Logo Icon - S shape with shopping tag
        CustomPaint(
          size: Size(size, size),
          painter: SideLogoPainter(color: color ?? SideColors.secondary),
        ),
        if (showText) ...[
          const SizedBox(height: 8),
          Text(
            'SIDE',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: size * 0.4,
              fontWeight: FontWeight.bold,
              color: color ?? SideColors.white,
              letterSpacing: 4,
            ),
          ),
        ],
      ],
    );
  }
}

/// Custom painter for the SIDE logo
class SideLogoPainter extends CustomPainter {
  final Color color;

  SideLogoPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Draw S shape
    final path = Path();
    
    // Upper curve of S
    path.moveTo(size.width * 0.7, size.height * 0.15);
    path.cubicTo(
      size.width * 0.3, size.height * 0.1,
      size.width * 0.2, size.height * 0.35,
      size.width * 0.5, size.height * 0.45,
    );
    
    // Lower curve of S
    path.cubicTo(
      size.width * 0.8, size.height * 0.55,
      size.width * 0.7, size.height * 0.85,
      size.width * 0.3, size.height * 0.8,
    );

    canvas.drawPath(path, paint);

    // Draw shopping tag circle at top right
    canvas.drawCircle(
      Offset(size.width * 0.75, size.height * 0.2),
      size.width * 0.08,
      fillPaint,
    );

    // Draw small line for tag
    final tagPath = Path();
    tagPath.moveTo(size.width * 0.8, size.height * 0.12);
    tagPath.lineTo(size.width * 0.85, size.height * 0.05);
    canvas.drawPath(tagPath, paint..strokeWidth = size.width * 0.05);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// SIDE Header with Logo
class SideHeader extends StatelessWidget {
  final bool showNotification;
  final VoidCallback? onNotificationTap;

  const SideHeader({
    super.key,
    this.showNotification = false,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (showNotification)
            IconButton(
              icon: const Icon(
                Icons.notifications_outlined,
                color: SideColors.secondary,
                size: 28,
              ),
              onPressed: onNotificationTap,
            )
          else
            const SizedBox(width: 48),
          const SideLogo(size: 50, showText: true),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}
