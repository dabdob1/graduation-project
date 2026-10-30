import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../theme/app_colors.dart';

/// Shared Figma corner artwork used by the authentication screens.
class AuthDecorations extends StatelessWidget {
  const AuthDecorations({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Stack(
        fit: StackFit.expand,
        children: [
          const ColoredBox(color: AppColors.onboardingBackground),
          Positioned(
            left: -97.41,
            top: -99.54,
            width: 264.555,
            height: 234.484,
            child: Center(
              child: Transform.rotate(
                angle: 78.32 * 3.141592653589793 / 180,
                child: SvgPicture.asset(
                  'assets/figma/auth/decoration_top.svg',
                  width: 191.789,
                  height: 230.499,
                ),
              ),
            ),
          ),
          Positioned(
            left: constraints.maxWidth / 2 + 3.47,
            top: constraints.maxHeight - 133.12,
            width: 285.758,
            height: 264.477,
            child: Center(
              child: Transform.rotate(
                angle: 67.88 * 3.141592653589793 / 180,
                child: SvgPicture.asset(
                  'assets/figma/auth/decoration_bottom.svg',
                  width: 191.789,
                  height: 230.499,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
