import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_animations.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';

class HouseholdUnitPicker extends StatelessWidget {
  final String unit;
  final double value;
  final ValueChanged<double> onChanged;

  const HouseholdUnitPicker({
    super.key,
    required this.unit,
    required this.value,
    required this.onChanged,
  });

  static const List<double> _quickAmounts = [
    0.5,
    1.0,
    1.5,
    2.0,
    2.5,
    3.0,
    4.0,
    5.0,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: AppRadius.mdAll,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$value $unit',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
              ),
              Row(
                children: [
                  _QuantityButton(
                    icon: Icons.remove_rounded,
                    onPressed: () {
                      if (value > 0.5) onChanged(value - 0.5);
                    },
                  ),
                  SizedBox(width: AppSpacing.sm.w),
                  _QuantityButton(
                    icon: Icons.add_rounded,
                    onPressed: () => onChanged(value + 0.5),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: AppSpacing.md.h),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.primary,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withValues(alpha: 0.12),
            ),
            child: Slider(
              value: value,
              min: 0.5,
              max: 10.0,
              divisions: 19,
              label: '$value $unit',
              onChanged: onChanged,
            ),
          ),
          SizedBox(height: AppSpacing.sm.h),
          Wrap(
            spacing: AppSpacing.sm.w,
            runSpacing: AppSpacing.sm.h,
            children: _quickAmounts.map((q) {
              final isSelected = value == q;
              return Material(
                color: isSelected
                    ? AppColors.primaryContainer
                    : AppColors.surface,
                borderRadius: AppRadius.pillAll,
                child: InkWell(
                  onTap: () => onChanged(q),
                  borderRadius: AppRadius.pillAll,
                  child: AnimatedContainer(
                    duration: AppAnimations.fast,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.md.w,
                      vertical: AppSpacing.xs.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: AppRadius.pillAll,
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.border,
                      ),
                    ),
                    child: Text(
                      '$q',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: isSelected
                                ? AppColors.onPrimaryContainer
                                : AppColors.textSecondary,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _QuantityButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryContainer,
      borderRadius: AppRadius.smAll,
      child: InkWell(
        onTap: onPressed,
        borderRadius: AppRadius.smAll,
        child: SizedBox(
          width: 44.w,
          height: 44.w,
          child: Icon(icon, color: AppColors.primary, size: 22.sp),
        ),
      ),
    );
  }
}
