import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../providers/weight_provider.dart';

class WeightAddFormCard extends ConsumerWidget {
  final TextEditingController weightController;
  final TextEditingController heightController;
  final TextEditingController noteController;
  final VoidCallback onCancel;
  final VoidCallback onSaved;

  const WeightAddFormCard({
    super.key,
    required this.weightController,
    required this.heightController,
    required this.noteController,
    required this.onCancel,
    required this.onSaved,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addWeightNotifierProvider);
    final notifier = ref.read(addWeightNotifierProvider.notifier);

    return AppCard(
      elevation: 0,
      padding: EdgeInsets.all(AppSpacing.xl.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Weka Uzito Mpya',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          SizedBox(height: AppSpacing.lg.h),
          AppTextField(
            label: 'Uzito (kg)',
            controller: weightController,
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
            onChanged: (value) {
              final weight = double.tryParse(value);
              if (weight != null) notifier.updateWeight(weight);
            },
          ),
          SizedBox(height: AppSpacing.md.h),
          AppTextField(
            label: 'Urefu (cm) — Si lazima ukishasainisha',
            controller: heightController,
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
            onChanged: (value) {
              notifier.updateHeight(double.tryParse(value));
            },
          ),
          SizedBox(height: AppSpacing.md.h),
          AppTextField(
            label: 'Maelezo (Si lazima)',
            controller: noteController,
            onChanged: notifier.updateNote,
          ),
          if (state.errorMessage != null) ...[
            SizedBox(height: AppSpacing.sm.h),
            Text(
              state.errorMessage!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.error,
                  ),
            ),
          ],
          SizedBox(height: AppSpacing.lg.h),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: 'Ghairi',
                  onPressed: onCancel,
                  isOutlined: true,
                ),
              ),
              SizedBox(width: AppSpacing.md.w),
              Expanded(
                child: AppButton(
                  text: 'Hifadhi',
                  onPressed: () async {
                    if (weightController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Tafadhali weka uzito'),
                        ),
                      );
                      return;
                    }
                    final success = await notifier.submit();
                    if (success && context.mounted) {
                      onSaved();
                    }
                  },
                  isLoading: state.isSubmitting,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
