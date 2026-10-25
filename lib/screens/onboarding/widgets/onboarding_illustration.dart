import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Rebuilds the three Figma illustrations from their exported SVG layers.
class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({required this.pageIndex, super.key});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    final asset = switch (pageIndex) {
      0 => 'assets/figma/dementia_bro.svg',
      1 => 'assets/figma/medical_care_bro.svg',
      _ => 'assets/figma/emergency_call.svg',
    };
    return LayoutBuilder(
      builder: (context, constraints) => SizedBox(
        width: constraints.maxWidth,
        height: constraints.maxHeight,
        child: FittedBox(fit: BoxFit.contain, child: SvgPicture.asset(asset)),
      ),
    );
  }
}
