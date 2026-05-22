import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../models/progress_models.dart';
import 'progress_status_chip.dart';

class ProgressStreakGoalCard extends StatelessWidget {
  final ProgressData data;

  const ProgressStreakGoalCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      elevation: 0,
      padding: EdgeInsets.all(AppSpacing.xl.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '🔄 Endelea Hivyo!',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const Spacer(),
              ProgressStatusChip(
                label: 'Mfululizo wa Wiki',
                color: AppColors.accent,
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xl.h),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(AppSpacing.md.w),
                decoration: BoxDecoration(
                  color: AppColors.accentContainer,
                  shape: BoxShape.circle,
                ),
                child: Text('🔥', style: TextStyle(fontSize: 22.sp)),
              ),
              SizedBox(width: AppSpacing.lg.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mfululizo wa wiki ${data.streak}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  SizedBox(height: AppSpacing.xs.h),
                  Text(
                    'ya lishe sawasawa',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xl.h),
          Divider(color: AppColors.border.withValues(alpha: 0.6)),
          SizedBox(height: AppSpacing.xl.h),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(AppSpacing.md.w),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Text('🎯', style: TextStyle(fontSize: 22.sp)),
              ),
              SizedBox(width: AppSpacing.lg.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Unakaribia lengo lako:',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                    SizedBox(height: AppSpacing.xs.h),
                    Text(
                      'Uzito Wenye Afya',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.secondary,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.lg.h),
          ClipRRect(
            borderRadius: AppRadius.mdAll,
            child: LinearProgressIndicator(
              value: data.goalProgress.clamp(0.0, 1.0),
              minHeight: 8.h,
              backgroundColor: AppColors.border,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppColors.secondary),
            ),
          ),
          SizedBox(height: AppSpacing.sm.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Mwanzo',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textTertiary,
                    ),
              ),
              Text(
                '${(data.goalProgress * 100).toInt()}% kamili',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.secondary,
                    ),
              ),
              Text(
                'Lengo',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textTertiary,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
