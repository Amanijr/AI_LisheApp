/// Onboarding flow step indices (main path).
class OnboardingSteps {
  OnboardingSteps._();

  static const int total = 8;

  static const int welcome = 0;
  static const int goal = 1;
  static const int activity = 2;
  static const int basicInfo = 3;
  static const int age = 4;
  static const int dietType = 5;
  static const int allergies = 6;
  static const int preferredFoods = 7;

  static double progress(int step) {
    if (step <= 0) return 0;
    return (step / total).clamp(0.0, 1.0);
  }

  static String label(int step) => 'Step $step of $total';
}
