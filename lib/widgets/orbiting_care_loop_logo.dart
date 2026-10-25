import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Animates the three independently stored dots while the logo stays still.
class OrbitingCareLoopLogo extends StatefulWidget {
  const OrbitingCareLoopLogo({super.key});

  @override
  State<OrbitingCareLoopLogo> createState() => _OrbitingCareLoopLogoState();
}

class _OrbitingCareLoopLogoState extends State<OrbitingCareLoopLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Match the continuous, linear two-second motion from the Figma screen.
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2005),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The base logo and each moving dot use the same SVG canvas, so the dots
    // stay aligned with the orbit without masking or redrawing the artwork.
    return SizedBox(
      width: 121,
      height: 130,
      child: OverflowBox(
        minWidth: 154,
        maxWidth: 154,
        minHeight: 153,
        maxHeight: 153,
        child: SizedBox(
          width: 154,
          height: 153,
          child: Stack(
            children: [
              SvgPicture.asset(
                'assets/figma/care_loop_logo.svg',
                width: 154,
                height: 153,
              ),
              RotationTransition(
                turns: _controller,
                // Coordinates match the centre of the dotted orbit in its SVG.
                alignment: const Alignment(-.081, .163),
                child: Stack(
                  children: [
                    SvgPicture.asset(
                      'assets/figma/circle_navy.svg',
                      width: 154,
                      height: 153,
                    ),
                    SvgPicture.asset(
                      'assets/figma/circle_light.svg',
                      width: 154,
                      height: 153,
                    ),
                    SvgPicture.asset(
                      'assets/figma/circle_blue.svg',
                      width: 154,
                      height: 153,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
