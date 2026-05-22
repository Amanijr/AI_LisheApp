import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/component_styles.dart';
import '../../../core/widgets/app_button.dart' show AppButton, AppButtonVariant;
import '../../../core/widgets/app_card.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_footer.dart';
import '../widgets/onboarding_form_section.dart';
import '../widgets/onboarding_step_page.dart';
import '../widgets/onboarding_steps.dart';

class BasicInfoPage extends ConsumerStatefulWidget {
  const BasicInfoPage({super.key});

  @override
  ConsumerState<BasicInfoPage> createState() => _BasicInfoPageState();
}

class _BasicInfoPageState extends ConsumerState<BasicInfoPage> {
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();

  bool get _isFormValid =>
      _weightController.text.isNotEmpty && _heightController.text.isNotEmpty;

  double? _bmi;
  String _bmiMessage = '';
  String _bmiSecondaryMessage = '';
  Color _bmiMessageColor = AppColors.onPrimaryContainer;
  Color _bmiContainerColor = AppColors.primaryContainer;
  IconData _bmiIcon = Icons.info_outline_rounded;

  String _bmiCategory() {
    if (_bmi == null) return 'unknown';
    if (_bmi! < 18.5) return 'underweight';
    if (_bmi! < 25) return 'normal';
    return 'overweight';
  }

  void _calculateBMI() {
    if (_weightController.text.isEmpty || _heightController.text.isEmpty) {
      return;
    }
    try {
      final weight = double.parse(_weightController.text);
      final heightInCm = double.parse(_heightController.text);
      final heightInMeters = heightInCm / 100;
      final calculatedBMI = weight / (heightInMeters * heightInMeters);

      setState(() {
        _bmi = calculatedBMI;
        if (calculatedBMI < 18.5) {
          _bmiMessage =
              'Your BMI is ${calculatedBMI.toStringAsFixed(2)}, which is considered underweight.';
          _bmiSecondaryMessage =
              'Follow nutrition and strength-building recommendations to regain a healthy weight.';
          _bmiMessageColor = AppColors.warning;
          _bmiContainerColor = AppColors.accentContainer;
          _bmiIcon = Icons.warning_amber_rounded;
        } else if (calculatedBMI < 25) {
          _bmiMessage =
              'Your BMI is ${calculatedBMI.toStringAsFixed(2)}, which is in the healthy range.';
          _bmiSecondaryMessage =
              'Keep up balanced meals and regular movement to stay healthy.';
          _bmiMessageColor = AppColors.onPrimaryContainer;
          _bmiContainerColor = AppColors.primaryContainer;
          _bmiIcon = Icons.check_circle_outline_rounded;
        } else {
          _bmiMessage =
              'Your BMI is ${calculatedBMI.toStringAsFixed(2)}, which is considered overweight.';
          _bmiSecondaryMessage =
              'Use our recommendations to reduce risk and improve your weight safely.';
          _bmiMessageColor = AppColors.error;
          _bmiContainerColor = const Color(0xFFFFEBEE);
          _bmiIcon = Icons.warning_amber_rounded;
        }
      });
    } catch (_) {}
  }

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingStepPage(
      step: OnboardingSteps.basicInfo,
      title: 'Tell us about you',
      subtitle: "We'll use this to calculate your calorie needs",
      body: AppCard(
        elevation: 0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OnboardingFormSection(
              emoji: '⚖️',
              label: 'Weight',
              child: TextField(
                controller: _weightController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,1}$')),
                ],
                onChanged: (_) {
                  setState(() {});
                  _calculateBMI();
                },
                decoration: ComponentStyles.inputDecoration(
                  context: context,
                  label: 'Weight',
                  hint: 'kg',
                ),
              ),
            ),
            SizedBox(height: AppSpacing.xxl),
            OnboardingFormSection(
              emoji: '📏',
              label: 'Height',
              child: TextField(
                controller: _heightController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,1}$')),
                ],
                onChanged: (_) {
                  setState(() {});
                  _calculateBMI();
                },
                decoration: ComponentStyles.inputDecoration(
                  context: context,
                  label: 'Height',
                  hint: 'cm',
                ),
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Container(
                key: ValueKey<String>(_bmiMessage),
                margin: EdgeInsets.only(top: AppSpacing.xxl),
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: _bmiContainerColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(_bmiIcon, color: _bmiMessageColor, size: 22),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _bmi != null
                                ? _bmiMessage
                                : 'Your height and weight help us determine your body composition and calorie requirements.',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  color: _bmiMessageColor,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          if (_bmi != null) ...[
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              _bmiSecondaryMessage,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: _bmiMessageColor),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_bmi != null && _bmiCategory() != 'normal') ...[
              SizedBox(height: AppSpacing.lg),
              AppButton(
                text: 'View Recommendations',
                variant: AppButtonVariant.tonal,
                onPressed: () {
                  context.pushNamed(
                    'bmiRecommendations',
                    extra: {
                      'bmi': _bmi,
                      'category': _bmiCategory(),
                    },
                  );
                },
              ),
            ],
          ],
        ),
      ),
      footer: OnboardingFooter(
        enabled: _isFormValid,
        disabledLabel: 'Complete all fields to continue',
        onPressed: !_isFormValid
            ? null
            : () {
                HapticFeedback.mediumImpact();
                final notifier =
                    ref.read(onboardingControllerProvider.notifier);
                final state = ref.read(onboardingControllerProvider);
                notifier.setBasicInfo(
                  birthYear: state.birthYear,
                  weight: double.parse(_weightController.text),
                  height: double.parse(_heightController.text),
                  activityLevel: state.activityLevel ?? '',
                );
                context.pushNamed('ageStep');
              },
      ),
    );
  }
}
