import 'package:flutter/material.dart';
import '../core/constants/side_colors.dart';

/// SIDE Premium Card Widget with Signature Navy Arc
/// Used throughout the app for the floating card effect
class SideCard extends StatelessWidget {
  final Widget child;
  final bool showArc;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final bool fullBleed;
  final Widget? headerWidget;

  const SideCard({
    super.key,
    required this.child,
    this.showArc = true,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.fullBleed = false,
    this.headerWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? (fullBleed ? double.infinity : null),
      height: height,
      margin: margin ?? (fullBleed 
          ? EdgeInsets.zero 
          : const EdgeInsets.symmetric(horizontal: 24)),
      decoration: BoxDecoration(
        color: SideColors.cream,
        borderRadius: fullBleed 
            ? const BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              )
            : BorderRadius.circular(32),
        boxShadow: fullBleed ? null : [
          BoxShadow(
            color: SideColors.shadowColor,
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: fullBleed 
            ? const BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              )
            : BorderRadius.circular(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showArc) _buildNavyArc(),
            if (headerWidget != null) headerWidget!,
            Flexible(
              child: Padding(
                padding: padding ?? const EdgeInsets.all(24),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavyArc() {
    return CustomPaint(
      painter: NavyArcPainter(),
      size: const Size(double.infinity, 60),
    );
  }
}

/// Custom Painter for the Signature Asymmetrical Navy Arc
class NavyArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = SideColors.primary
      ..style = PaintingStyle.fill;

    final path = Path();
    
    // Start from top-left
    path.moveTo(0, 0);
    
    // Line to top-right
    path.lineTo(size.width, 0);
    
    // Asymmetrical curve going down
    path.quadraticBezierTo(
      size.width * 0.75,
      size.height * 0.9,
      size.width * 0.5,
      size.height * 0.8,
    );
    
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height * 0.7,
      0,
      size.height * 0.3,
    );
    
    // Close the path
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Full-Bleed Card for content screens
class SideFullBleedCard extends StatelessWidget {
  final Widget child;
  final Widget? headerIcon;
  final EdgeInsetsGeometry? padding;

  const SideFullBleedCard({
    super.key,
    required this.child,
    this.headerIcon,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: SideColors.cream,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
          ),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
          ),
          child: Column(
            children: [
              // Navy Arc with optional icon
              Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    painter: NavyArcPainter(),
                    size: const Size(double.infinity, 60),
                  ),
                  if (headerIcon != null)
                    Positioned(
                      top: 10,
                      child: headerIcon!,
                    ),
                ],
              ),
              // Content
              Expanded(
                child: Padding(
                  padding: padding ?? const EdgeInsets.all(20),
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
