import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';

class BMIGauge extends StatelessWidget {
  final double bmi;

  const BMIGauge({super.key, required this.bmi});

  @override
  Widget build(BuildContext context) {
    final category = _getBMICategory(bmi);
    final color = _getBMIColor(bmi);

    return Column(
      children: [
        Text(
          bmi.toStringAsFixed(1),
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: color,
              ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.sm.w,
            vertical: AppSpacing.xs.h,
          ),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: AppRadius.pillAll,
          ),
          child: Text(
            category,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        SizedBox(height: AppSpacing.sm.h),
        SizedBox(
          height: 6.h,
          child: ClipRRect(
            borderRadius: AppRadius.xsAll,
            child: LinearProgressIndicator(
              value: _getBMIProgress(bmi),
              backgroundColor: AppColors.border,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ),
        SizedBox(height: AppSpacing.xs.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '18.5',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.secondary,
                  ),
            ),
            Text(
              '25',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.success,
                  ),
            ),
            Text(
              '30',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.warning,
                  ),
            ),
          ],
        ),
      ],
    );
  }

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Upungufu';
    if (bmi < 25) return 'Kawaida';
    if (bmi < 30) return 'Kupita Kiasi';
    return 'Unene';
  }

  Color _getBMIColor(double bmi) {
    if (bmi < 18.5) return AppColors.secondary;
    if (bmi < 25) return AppColors.success;
    if (bmi < 30) return AppColors.warning;
    return AppColors.error;
  }

  double _getBMIProgress(double bmi) {
    if (bmi < 18.5) return bmi / 40;
    if (bmi < 25) return (bmi - 18.5) / 40 + 0.46;
    if (bmi < 30) return (bmi - 25) / 40 + 0.62;
    return 0.75 + (bmi - 30) / 80;
  }
}
