import 'package:flutter/material.dart';

// Soft ellipse used as a decorative background layer on the splash screen.
class DecorativeGlow extends StatelessWidget {
  const DecorativeGlow({
    required this.width,
    required this.height,
    required this.color,
    super.key,
  });

  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.elliptical(width / 2, height / 2),
        ),
        gradient: RadialGradient(
          colors: [color, color.withValues(alpha: 0)],
          stops: const [0, 1],
        ),
      ),
    );
  }
}
