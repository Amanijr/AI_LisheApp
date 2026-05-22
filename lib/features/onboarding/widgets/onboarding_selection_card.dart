import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_animations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/app_card.dart';

/// Single- or multi-select option card for onboarding choices.
class OnboardingSelectionCard extends StatelessWidget {
  final String? emoji;
  final IconData? icon;
  final String title;
  final String description;
  final String? subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const OnboardingSelectionCard({
    super.key,
    this.emoji,
    this.icon,
    required this.title,
    required this.description,
    this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.md.h),
      child: AppCard(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        elevation: isSelected ? 1 : 0,
        color: isSelected ? AppColors.primaryContainer : null,
        padding: EdgeInsets.all(AppSpacing.lg.w),
        child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(AppSpacing.md.w),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.12)
                      : AppColors.surfaceVariant,
                  borderRadius: AppRadius.smAll,
                ),
                child: emoji != null
                    ? Text(emoji!, style: TextStyle(fontSize: 26.sp))
                    : Icon(
                        icon ?? Icons.circle_outlined,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        size: 26.sp,
                      ),
              ),
              SizedBox(width: AppSpacing.lg.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? AppColors.onPrimaryContainer
                                : null,
                          ),
                    ),
                    if (subtitle != null) ...[
                      SizedBox(height: AppSpacing.xxs.h),
                      Text(
                        subtitle!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.primary,
                            ),
                      ),
                    ],
                    SizedBox(height: AppSpacing.xs.h),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.35,
                          ),
                    ),
                  ],
                ),
              ),
              AnimatedSwitcher(
                duration: AppAnimations.fast,
                child: Icon(
                  isSelected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked,
                  key: ValueKey(isSelected),
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.textTertiary,
                  size: 24.sp,
                ),
              ),
            ],
          ),
      ),
    );
  }
}
