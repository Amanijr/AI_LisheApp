import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../models/progress_models.dart';

class ProgressWeeklyHeroCard extends StatelessWidget {
  final ProgressData data;
  final String lastUpdatedLabel;

  const ProgressWeeklyHeroCard({
    super.key,
    required this.data,
    required this.lastUpdatedLabel,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      elevation: 0,
      padding: EdgeInsets.zero,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: AppColors.primaryGradient,
      ),
      borderRadius: AppRadius.xlAll,
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.xl.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(AppSpacing.md.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.local_fire_department_rounded,
                    color: Colors.white,
                    size: 24.sp,
                  ),
                ),
                SizedBox(width: AppSpacing.md.w),
                Text(
                  'Maendeleo ya Wiki',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                ),
                const Spacer(),
                Container(
                  padding: EdgeInsets.all(AppSpacing.sm.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: AppRadius.mdAll,
                  ),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.white,
                    size: 24.sp,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.xl.h),
            Text(
              'Umeweka milo ${data.weeklyMealsLogged} na protini ${data.weeklyProtein}g wiki hii.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            SizedBox(height: AppSpacing.xl.h),
            ClipRRect(
              borderRadius: AppRadius.mdAll,
              child: LinearProgressIndicator(
                value: data.weeklyProgress.clamp(0.0, 1.0),
                minHeight: 10.h,
                backgroundColor: Colors.white.withValues(alpha: 0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
            SizedBox(height: AppSpacing.sm.h),
            Row(
              children: [
                Text(
                  'Maendeleo: ${(data.weeklyProgress * 100).toInt()}%',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const Spacer(),
                Icon(
                  Icons.schedule_rounded,
                  color: Colors.white.withValues(alpha: 0.75),
                  size: 14.sp,
                ),
                SizedBox(width: AppSpacing.xs.w),
                Text(
                  'Imesasishwa $lastUpdatedLabel',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.75),
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
