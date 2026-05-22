import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../auth/domain/entities/user.dart';
import '../../data/models/bmi_model.dart';
import '../../domain/entities/weight_entry.dart';
import 'bmi_gauge.dart';

class WeightSummaryCard extends StatelessWidget {
  final AsyncValue<WeightEntry?> currentWeightAsync;
  final AsyncValue<BmiModel?> bmiAsync;
  final User? user;

  const WeightSummaryCard({
    super.key,
    required this.currentWeightAsync,
    required this.bmiAsync,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      elevation: 0,
      padding: EdgeInsets.all(AppSpacing.xl.w),
      child: Row(
        children: [
          Expanded(child: _buildWeightColumn(context)),
          Container(
            width: 1,
            height: 72.h,
            color: AppColors.border,
          ),
          Expanded(child: _buildBmiColumn(context)),
        ],
      ),
    );
  }

  Widget _buildWeightColumn(BuildContext context) {
    return Column(
      children: [
        Text(
          'Uzito wa Sasa',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        SizedBox(height: AppSpacing.xs.h),
        currentWeightAsync.when(
          loading: () => const LoadingIndicator(size: 24),
          error: (_, __) => Text(
            '--',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          data: (entry) {
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      entry?.weight.toStringAsFixed(1) ?? '--',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                    ),
                    Text(
                      ' kg',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
                if (user?.targetWeight != null && entry != null)
                  Padding(
                    padding: EdgeInsets.only(top: AppSpacing.xs.h),
                    child: Text(
                      'Lengo: ${user!.targetWeight!.toStringAsFixed(1)} kg',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildBmiColumn(BuildContext context) {
    return Column(
      children: [
        Text(
          'BMI',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        SizedBox(height: AppSpacing.xs.h),
        bmiAsync.when(
          loading: () => const LoadingIndicator(size: 24),
          error: (_, __) => Text(
            '--',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          data: (bmi) {
            if (bmi == null) {
              return Column(
                children: [
                  Text(
                    '--',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    'Weka urefu',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.warning,
                        ),
                  ),
                ],
              );
            }
            return BMIGauge(bmi: bmi.bmi);
          },
        ),
      ],
    );
  }
}
