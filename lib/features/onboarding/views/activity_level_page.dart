import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_footer.dart';
import '../widgets/onboarding_info_tip.dart';
import '../widgets/onboarding_selection_card.dart';
import '../widgets/onboarding_step_page.dart';
import '../widgets/onboarding_steps.dart';

class ActivityLevelPage extends ConsumerStatefulWidget {
  const ActivityLevelPage({super.key});

  @override
  ConsumerState<ActivityLevelPage> createState() => _ActivityLevelPageState();
}

class _ActivityLevelPageState extends ConsumerState<ActivityLevelPage> {
  String? _activityLevel;

  final List<Map<String, dynamic>> _activityLevels = [
    {
      'icon': '🛋️',
      'title': 'Sedentary',
      'description': 'Little or no exercise',
    },
    {
      'icon': '🚶',
      'title': 'Lightly Active',
      'description': 'Light exercise 1-3 days/week',
    },
    {
      'icon': '🏃',
      'title': 'Moderately Active',
      'description': 'Moderate exercise 3-5 days/week',
    },
    {
      'icon': '🚴‍♀️',
      'title': 'Very Active',
      'description': 'Hard exercise 6-7 days/week',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return OnboardingStepPage(
      step: OnboardingSteps.activity,
      title: 'Activity Level',
      subtitle: 'How active are you on a daily basis?',
      body: Column(
        children: [
          ..._activityLevels.map((activity) {
            final title = activity['title'] as String;
            return OnboardingSelectionCard(
              emoji: activity['icon'] as String,
              title: title,
              description: activity['description'] as String,
              isSelected: _activityLevel == title,
              onTap: () => setState(() => _activityLevel = title),
            );
          }),
          const OnboardingInfoTip(
            message:
                'Your activity level helps us calculate your daily calorie needs more accurately.',
          ),
        ],
      ),
      footer: OnboardingFooter(
        enabled: _activityLevel != null,
        disabledLabel: 'Select your activity level',
        onPressed: _activityLevel == null
            ? null
            : () {
                HapticFeedback.mediumImpact();
                final notifier =
                    ref.read(onboardingControllerProvider.notifier);
                final state = ref.read(onboardingControllerProvider);
                notifier.setBasicInfo(
                  birthYear: state.birthYear,
                  weight: state.weight ?? 0,
                  height: state.height ?? 0,
                  activityLevel: _activityLevel!,
                );
                context.pushNamed('basicInfoStep');
              },
      ),
    );
  }
}
