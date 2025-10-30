class OnboardingData {
  final String title;
  final String description;
  final String image;

  OnboardingData({
    required this.title,
    required this.description,
    required this.image,
  });

  static List<OnboardingData> pages = [
    OnboardingData(
      title: 'Manage your tasks',
      description: 'You can easily manage all of your daily tasks in DoMe for free',
      image: 'assets/images/rafiki.png',
    ),
    OnboardingData(
      title: 'Create daily routine',
      description: 'In Uptodo you can create your personalized routine to stay productive',
      image: 'assets/images/charts.png',
    ),
    OnboardingData(
      title: 'Organize your tasks',
      description: 'You can organize your daily tasks by adding your tasks into separate categories',
      image: 'assets/images/at-work.png',
    ),
  ];
}