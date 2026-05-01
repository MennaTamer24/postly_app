class OnboardingModel {
  final String image, title, description;
  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });

  static List<OnboardingModel> list = [
    OnboardingModel(
      image: 'assets/images/onboarding/onboarding(1).png',
      title: "Connect Through Words",
      description:
          "Experience a fluid, living space designed for speed and authentic expression.",
    ),
    OnboardingModel(
      image: 'assets/images/onboarding/onboarding(2).png',
      title: "Join the Community",
      description:
          "Connect with others who value depth and clarity. Your momentum starts here.",
    ),
    OnboardingModel(
      image: 'assets/images/onboarding/onboarding(3).png',
      title: "Express Yourself",
      description:
          "Share your thoughts and ideas through clean, text-based posts.",
    ),
  ];
}
