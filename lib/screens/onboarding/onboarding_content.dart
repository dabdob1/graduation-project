// This data model stores the text shown on each onboarding slide and is used to render the three Figma screens.
class OnboardingContent {
  // Creates one onboarding page with a title and body text.
  const OnboardingContent({required this.title, required this.description});

  // The heading displayed at the top of the onboarding page.
  final String title;

  // The supporting message explaining the feature or benefit on this page.
  final String description;

  // Contains the three onboarding screens shown in sequence during first-time app setup.
  static const pages = [
    OnboardingContent(
      // First screen: emphasizes staying connected with family and caregivers.
      title: 'Stay Connected',
      description:
          'Keep your loved ones safe and stay connected, wherever you are.',
    ),
    OnboardingContent(
      // Second screen: highlights the AI-powered fall detection feature.
      title: 'Smart Fall Detection',
      description:
          'AI-powered technology helps detect falls and alert you when it matters most',
    ),
    OnboardingContent(
      // Third screen: presents the emergency response capability for urgent situations.
      title: 'Quick Emergency Response',
      description:
          'Get instant alerts and reach help when your loved ones need it most.',
    ),
  ];
}
