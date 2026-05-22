import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_card.dart';

class ActionPlanCard extends StatelessWidget {
  final double currentWeight;
  final double targetWeight;
  final double height;
  final String gender;

  const ActionPlanCard({
    super.key,
    required this.currentWeight,
    required this.targetWeight,
    required this.height,
    required this.gender,
  });

  @override
  Widget build(BuildContext context) {
    final difference = targetWeight - currentWeight;
    final isGain = difference > 0;
    final weeks = difference.abs() / 0.5;
    final goalDate = DateTime.now().add(Duration(days: (weeks * 7).round()));
    final progressValue = targetWeight > 0
        ? (currentWeight / targetWeight).clamp(0.0, 1.0)
        : 0.0;

    return AppCard(
      elevation: 0,
      padding: EdgeInsets.all(AppSpacing.xl.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.track_changes_rounded,
                color: AppColors.primary,
                size: 22.sp,
              ),
              SizedBox(width: AppSpacing.sm.w),
              Text(
                'Mpango wa Kufikia Lengo',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.lg.h),
          Container(
            padding: EdgeInsets.all(AppSpacing.lg.w),
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              borderRadius: AppRadius.mdAll,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Lengo: ${targetWeight.toStringAsFixed(1)} kg',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      isGain ? 'Ongeza uzito' : 'Punguza uzito',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: isGain ? AppColors.secondary : AppColors.success,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.md.h),
                ClipRRect(
                  borderRadius: AppRadius.mdAll,
                  child: LinearProgressIndicator(
                    value: progressValue,
                    minHeight: 8.h,
                    backgroundColor: AppColors.border,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isGain ? AppColors.secondary : AppColors.success,
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.md.h),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 16.sp,
                      color: AppColors.textSecondary,
                    ),
                    SizedBox(width: AppSpacing.sm.w),
                    Expanded(
                      child: Text(
                        'Tarehe ya kukadiriwa: ${goalDate.day}/${goalDate.month}/${goalDate.year}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.lg.h),
          Text(
            'Hatua za Kufuata:',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          SizedBox(height: AppSpacing.sm.h),
          ..._getActionSteps(isGain).map(
            (step) => Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.sm.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_outline_rounded,
                    size: 18.sp,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: AppSpacing.sm.w),
                  Expanded(
                    child: Text(
                      step,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<String> _getActionSteps(bool isGain) {
    if (isGain) {
      return [
        'Ongeza kalori 500 kwa siku kwa kula mara kwa mara',
        'Kula vyakula vyenye protini nyingi kama nyama, samaki, maharage',
        'Ongeza mafuta yenye afya kama parachichi, karanga',
        'Fanya mazoezi ya kujenga misuli mara 3 kwa wiki',
      ];
    } else {
      return [
        'Punguza sukari na vinywaji vyenye sukari',
        'Ongeza mboga na matunda katika kila mlo',
        'Kunywa maji lita 2 kila siku',
        'Tembea kwa dakika 30 kila siku',
        'Punguza vyakula vya kukaanga na mafuta mengi',
      ];
    }
  }
}
