import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'dart:math' as math;

import '../auth_design_tokens.dart';
import '../../../theme/app_colors.dart';

/// Shared Figma corner artwork used by the authentication screens.
class AuthDecorations extends StatelessWidget {
  const AuthDecorations({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = math
            .min(
              constraints.maxWidth / AuthDesignTokens.referenceWidth,
              constraints.maxHeight / AuthDesignTokens.referenceHeight,
            )
            .clamp(0.6, 1.0)
            .toDouble();

        return Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: AppColors.onboardingBackground),
            Positioned(
              left: -97.41 * scale,
              top: -99.54 * scale,
              width: 264.555 * scale,
              height: 234.484 * scale,
              child: Center(
                child: Transform.rotate(
                  angle: 78.32 * math.pi / 180,
                  child: Transform.scale(
                    scale: scale,
                    child: SvgPicture.asset(
                      'assets/figma/auth/decoration_top.svg',
                      width: 191.789,
                      height: 230.499,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: constraints.maxWidth / 2 + 3.47 * scale,
              top: constraints.maxHeight - 133.12 * scale,
              width: 285.758 * scale,
              height: 264.477 * scale,
              child: Center(
                child: Transform.rotate(
                  angle: 67.88 * math.pi / 180,
                  child: Transform.scale(
                    scale: scale,
                    child: SvgPicture.asset(
                      'assets/figma/auth/decoration_bottom.svg',
                      width: 191.789,
                      height: 230.499,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
