import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/component_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_footer.dart';
import '../widgets/onboarding_form_section.dart';
import '../widgets/onboarding_info_tip.dart';
import '../widgets/onboarding_step_page.dart';
import '../widgets/onboarding_steps.dart';

class AgePage extends ConsumerStatefulWidget {
  const AgePage({super.key});

  @override
  ConsumerState<AgePage> createState() => _AgePageState();
}

class _AgePageState extends ConsumerState<AgePage> {
  final TextEditingController _ageController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  bool get _isValid => _ageController.text.isNotEmpty;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _ageController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingStepPage(
      step: OnboardingSteps.age,
      title: 'When were you born?',
      subtitle: 'Your birth year helps us personalize your nutrition plan',
      body: AppCard(
        elevation: 0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OnboardingFormSection(
              emoji: '🎂',
              label: 'Birth year',
              child: TextField(
                controller: _ageController,
                focusNode: _focusNode,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) => setState(() {}),
                decoration: ComponentStyles.inputDecoration(
                  context: context,
                  label: 'Year',
                  hint: 'e.g. 1995',
                  prefixIcon: const Icon(Icons.cake_outlined),
                ),
              ),
            ),
            const OnboardingInfoTip(
              title: 'Why we ask',
              icon: Icons.lightbulb_outline_rounded,
              message:
                  'We use your birth year to tailor calorie and nutrient recommendations. Metabolism can change with age.',
            ),
          ],
        ),
      ),
      footer: OnboardingFooter(
        enabled: _isValid,
        disabledLabel: 'Enter your birth year',
        onPressed: !_isValid
            ? null
            : () {
                HapticFeedback.mediumImpact();
                final notifier =
                    ref.read(onboardingControllerProvider.notifier);
                final state = ref.read(onboardingControllerProvider);
                notifier.setBasicInfo(
                  birthYear: int.parse(_ageController.text),
                  weight: state.weight ?? 0,
                  height: state.height ?? 0,
                  activityLevel: state.activityLevel ?? '',
                );
                context.pushNamed('dietTypeStep');
              },
      ),
    );
  }
}
