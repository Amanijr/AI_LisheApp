import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_animations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';

/// Multi-select row with checkbox — allergies, preferred foods, etc.
class OnboardingCheckCard extends StatelessWidget {
  final String? emoji;
  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? selectedAccent;

  const OnboardingCheckCard({
    super.key,
    this.emoji,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onTap,
    this.selectedAccent,
  });

  @override
  Widget build(BuildContext context) {
    final accent = selectedAccent ?? AppColors.primary;

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.md.h),
      child: Material(
        color: isSelected
            ? accent.withValues(alpha: 0.08)
            : AppColors.surfaceVariant,
        borderRadius: AppRadius.mdAll,
        child: InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          borderRadius: AppRadius.mdAll,
          child: AnimatedContainer(
            duration: AppAnimations.fast,
            padding: EdgeInsets.all(AppSpacing.lg.w),
            decoration: BoxDecoration(
              borderRadius: AppRadius.mdAll,
              border: Border.all(
                color: isSelected ? accent : AppColors.border,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                if (emoji != null)
                  Text(emoji!, style: TextStyle(fontSize: 28.sp)),
                if (emoji != null) SizedBox(width: AppSpacing.lg.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: isSelected ? accent : null,
                            ),
                      ),
                      SizedBox(height: AppSpacing.xxs.h),
                      Text(
                        description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
                Checkbox(
                  value: isSelected,
                  onChanged: (_) => onTap(),
                  activeColor: accent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
