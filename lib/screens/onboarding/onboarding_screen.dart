import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'onboarding_content.dart';
import 'widgets/onboarding_controls.dart';
import 'widgets/onboarding_illustration.dart';

// This widget manages the full onboarding flow and tracks which screen is currently visible.
class OnboardingScreen extends StatefulWidget {
  // Creates the onboarding screen with its default state.
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // Keeps track of the active onboarding page index.
  int _pageIndex = 0;

  // Updates the visible page when the user navigates forward or backward.
  void _showPage(int pageIndex) {
    setState(() => _pageIndex = pageIndex);
  }

  // Finalizes the onboarding flow by showing a confirmation message to the user.
  void _finishOnboarding() {
    // The main app home screen will be linked here when it is designed.
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Welcome to CareLoop!')));
  }

  @override
  Widget build(BuildContext context) {
    // Builds the complete onboarding screen inside a centered layout sized like the Figma design.
    return Scaffold(
      backgroundColor: AppColors.onboardingBackground,
      body: LayoutBuilder(
        builder: (context, constraints) {
          // The reference frame is 375 px wide; wider windows keep that
          // reading width and center it instead of stretching the controls.
          final contentWidth = constraints.maxWidth.clamp(0.0, 375.0);
          return Center(
            child: SizedBox(
              width: contentWidth,
              height: constraints.maxHeight,
              child: Padding(
                // These 24 px side insets match the Figma button/text margins.
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _OnboardingPage(
                  pageIndex: _pageIndex,
                  onBack: _pageIndex == 0
                      ? null
                      : () => _showPage(_pageIndex - 1),
                  onNext: _pageIndex == 2
                      ? _finishOnboarding
                      : () => _showPage(_pageIndex + 1),
                  onSkip: () => _showPage(2),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Displays one onboarding page with the illustration, text, indicator, and action buttons.
class _OnboardingPage extends StatelessWidget {
  // Creates a page layout using the current page index and callback handlers.
  const _OnboardingPage({
    required this.pageIndex,
    required this.onBack,
    required this.onNext,
    required this.onSkip,
  });

  // The currently selected page number in the onboarding sequence.
  final int pageIndex;

  // Called when the user taps the back button. Null when the first page is shown.
  final VoidCallback? onBack;

  // Called when the user continues to the next onboarding step.
  final VoidCallback onNext;

  // Called when the user skips the remaining onboarding steps.
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    // Fetches the content data for the current page to populate the title, description, and illustration.
    final page = OnboardingContent.pages[pageIndex];
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        final safeInsets = MediaQuery.viewPaddingOf(context);
        // Proportional placement follows the 375 × 812 Figma screen while
        // preserving room for the operating-system status and gesture areas.
        final skipTop = (height * .05).clamp(24.0, 42.0);
        final illustrationTop = (height * .15).clamp(
          safeInsets.top + 12,
          height * .22,
        );
        final illustrationHeight = (height * .355).clamp(120.0, 288.0);
        final textTop = (height * .53).clamp(
          illustrationTop + illustrationHeight + 12,
          height * .66,
        );
        final buttonBottom = (height * .09).clamp(
          safeInsets.bottom + 12,
          height * .18,
        );
        final buttonWidth = constraints.maxWidth;
        return Column(
          children: [
            // A Stack keeps the illustration, text, and controls aligned to
            // the same screen center while adapting their vertical positions.
            Expanded(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: skipTop,
                    right: 0,
                    child: SkipButton(onPressed: onSkip),
                  ),
                  Positioned(
                    top: illustrationTop,
                    left: 0,
                    right: 0,
                    height: illustrationHeight,
                    child: OnboardingIllustration(pageIndex: pageIndex),
                  ),
                  Positioned(
                    top: textTop,
                    left: 0,
                    right: 0,
                    child: Column(
                      children: [
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: AppColors.shadowBlue,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 14,
                            height: 1.45,
                            fontWeight: FontWeight.w400,
                            color: AppColors.mutedText,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _PageIndicator(activeIndex: pageIndex),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: buttonBottom,
                    child: Column(
                      children: [
                        if (onBack != null) ...[
                          OnboardingButton(
                            label: 'Back',
                            outlined: true,
                            width: buttonWidth,
                            onPressed: onBack!,
                          ),
                          const SizedBox(height: 8),
                        ],
                        OnboardingButton(
                          label: pageIndex == 2 ? 'Get Started' : 'Next',
                          width: buttonWidth,
                          onPressed: onNext,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

// Displays the three-step progress indicator for the onboarding screen.
class _PageIndicator extends StatelessWidget {
  // Tracks the currently active page number to highlight the matching indicator.
  const _PageIndicator({required this.activeIndex});

  // The index of the selected onboarding page.
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    // Provides screen-reader feedback so the current page state is announced correctly.
    return Semantics(
      label: 'Page ${activeIndex + 1} of 3',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          final selected = index == activeIndex;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            // Match the compact Figma indicator: one short pill and two dots.
            width: selected ? 39 : 17,
            height: 17,
            decoration: BoxDecoration(
              color: AppColors.pageIndicator,
              borderRadius: BorderRadius.circular(8),
            ),
          );
        }),
      ),
    );
  }
}
