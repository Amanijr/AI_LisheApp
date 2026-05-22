import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_radius.dart';
import '../../../../../core/constants/app_spacing.dart';
import '../../../../../core/router/routes.dart';
import '../../../../auth/domain/entities/user.dart';

class WelcomeCard extends StatelessWidget {
  final User? user;

  const WelcomeCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final parts = user?.fullName.split(' ') ?? [];
    final firstName = parts.isNotEmpty && parts.first.isNotEmpty
        ? parts.first
        : 'Mpendwa';

    return Container(
      padding: EdgeInsets.all(AppSpacing.xxl.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.lgAll,
        boxShadow: AppColors.softShadow(elevation: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Habari, $firstName!',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.textOnPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              if (user?.cohort != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.md.w,
                    vertical: AppSpacing.xs.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: AppRadius.pillAll,
                  ),
                  child: Text(
                    _getCohortDisplayName(user!.cohort!),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textOnPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
            ],
          ),
          SizedBox(height: AppSpacing.sm.h),
          Text(
            'Je, umekula leo? Weka milo yako ili kufuatilia lishe bora.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textOnPrimary.withValues(alpha: 0.92),
                ),
          ),
          SizedBox(height: AppSpacing.lg.h),
          FilledButton(
            onPressed: () => context.push(Routes.mealLogging),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.surface,
              foregroundColor: AppColors.primary,
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.xxl.w,
                vertical: AppSpacing.md.h,
              ),
              shape: RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
            ),
            child: const Text('Weka Mlo'),
          ),
        ],
      ),
    );
  }

  String _getCohortDisplayName(String cohortId) {
    switch (cohortId) {
      case 'mothers_children':
        return 'Mama na Mtoto';
      case 'adolescents':
        return 'Vijana';
      case 'ncd':
        return 'NCD';
      case 'malnutrition':
        return 'Utapiamlo';
      case 'school_students':
        return 'Mwanafunzi';
      default:
        return 'Mtu Mzima';
    }
  }
}
