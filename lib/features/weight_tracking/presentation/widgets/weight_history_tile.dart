import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/weight_entry.dart';

class WeightHistoryTile extends StatelessWidget {
  final WeightEntry entry;
  final double? change;

  const WeightHistoryTile({
    super.key,
    required this.entry,
    this.change,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      elevation: 0,
      margin: EdgeInsets.only(bottom: AppSpacing.sm.h),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg.w,
        vertical: AppSpacing.md.h,
      ),
      child: Row(
        children: [
          Container(
            width: 44.w,
            height: 44.w,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.monitor_weight_rounded,
              color: AppColors.primary,
              size: 22.sp,
            ),
          ),
          SizedBox(width: AppSpacing.md.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${entry.weight.toStringAsFixed(1)} kg',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                Text(
                  '${entry.recordedAt.day}/${entry.recordedAt.month}/${entry.recordedAt.year}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
          if (change != null && change != 0) _buildChangeBadge(context, change!),
        ],
      ),
    );
  }

  Widget _buildChangeBadge(BuildContext context, double change) {
    final isLoss = change < 0;
    final color = isLoss ? AppColors.success : AppColors.error;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm.w,
        vertical: AppSpacing.xs.h,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: AppRadius.pillAll,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isLoss ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
            size: 14.sp,
            color: color,
          ),
          SizedBox(width: AppSpacing.xs.w),
          Text(
            '${change.abs().toStringAsFixed(1)} kg',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
