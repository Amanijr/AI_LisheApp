import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/theme/component_styles.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_footer.dart';
import '../widgets/onboarding_screen_shell.dart';
import '../widgets/onboarding_selection_card.dart';

class BudgetPreferencePage extends ConsumerStatefulWidget {
  const BudgetPreferencePage({super.key});

  @override
  ConsumerState<BudgetPreferencePage> createState() =>
      _BudgetPreferencePageState();
}

class _BudgetPreferencePageState extends ConsumerState<BudgetPreferencePage> {
  String? _selectedBudgetOption;
  final TextEditingController _customBudgetController = TextEditingController();
  bool _isCustomBudget = false;

  final Map<String, Map<String, dynamic>> _budgetOptions = {
    'low': {
      'label': 'Low Budget',
      'amount': '2,000',
      'description': 'Low-cost local meals like ugali, beans, vegetables',
      'icon': '🔹',
    },
    'medium': {
      'label': 'Medium Budget',
      'amount': '5,000',
      'description': 'Balanced meals with more variety',
      'icon': '🔸',
    },
    'high': {
      'label': 'High Budget',
      'amount': '10,000+',
      'description': 'More diverse foods including meat, dairy, etc.',
      'icon': '🔺',
    },
  };

  @override
  void dispose() {
    _customBudgetController.dispose();
    super.dispose();
  }

  bool get _isValid =>
      _selectedBudgetOption != null ||
      (_isCustomBudget && _customBudgetController.text.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return OnboardingScreenShell(
      header: Column(
        children: [
          Row(
            children: [
              Material(
                color: AppColors.surfaceVariant,
                borderRadius: AppRadius.smAll,
                child: InkWell(
                  onTap: () => context.pop(),
                  borderRadius: AppRadius.smAll,
                  child: const Padding(
                    padding: EdgeInsets.all(10),
                    child: Icon(Icons.arrow_back_rounded, size: 20),
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.accentContainer,
                  borderRadius: AppRadius.pillAll,
                ),
                child: Text(
                  'OPTIONAL',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.onAccentContainer,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              TextButton(
                onPressed: () => context.go('/home'),
                child: const Text('Skip'),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xxxl),
          Text(
            'Food Budget Preference',
            textAlign: TextAlign.center,
            style: AppTypography.sectionTitle(brightness),
          ),
          SizedBox(height: AppSpacing.sm),
          Text(
            'How much can you spend on food daily?',
            textAlign: TextAlign.center,
            style: AppTypography.sectionSubtitle(brightness),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ..._budgetOptions.entries.map((entry) {
            final key = entry.key;
            final option = entry.value;
            final label = option['label'] as String;
            final amount = option['amount'] as String;
            return OnboardingSelectionCard(
              emoji: option['icon'] as String,
              title: label,
              subtitle: 'TZS $amount/day',
              description: option['description'] as String,
              isSelected: _selectedBudgetOption == key && !_isCustomBudget,
              onTap: () => setState(() {
                _selectedBudgetOption = key;
                _isCustomBudget = false;
              }),
            );
          }),
          SizedBox(height: AppSpacing.xxl),
          Text(
            'Or enter your budget:',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          SizedBox(height: AppSpacing.lg),
          TextField(
            controller: _customBudgetController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (_) {
              setState(() {
                if (_customBudgetController.text.isNotEmpty) {
                  _isCustomBudget = true;
                }
              });
            },
            decoration: ComponentStyles.inputDecoration(
              context: context,
              label: 'Custom amount',
              hint: 'Amount in TZS',
              prefixIcon: const Icon(Icons.payments_outlined),
            ),
          ),
        ],
      ),
      footer: OnboardingFooter(
        enabled: _isValid,
        enabledLabel: 'Finish',
        disabledLabel: 'Select an option to continue',
        trailingIcon: Icons.check_circle_rounded,
        onPressed: !_isValid
            ? null
            : () {
                HapticFeedback.mediumImpact();
                final notifier =
                    ref.read(onboardingControllerProvider.notifier);
                String budgetAmount;
                if (_isCustomBudget) {
                  budgetAmount = _customBudgetController.text;
                } else {
                  final option = _budgetOptions[_selectedBudgetOption]!;
                  budgetAmount = option['amount']
                      .toString()
                      .replaceAll(',', '')
                      .replaceAll('+', '');
                }
                notifier.setBudget(amount: budgetAmount, frequency: 'daily');
                context.go('/home');
              },
      ),
    );
  }
}
