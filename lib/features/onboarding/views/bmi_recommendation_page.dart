import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_scaffold.dart';

class BMIRecommendationPage extends StatelessWidget {
  final double bmi;
  final String category;
  final String? message;

  const BMIRecommendationPage({
    super.key,
    required this.bmi,
    required this.category,
    this.message,
  });

  String get _statusText {
    if (category == 'underweight') {
      return bmi < 16 ? 'Severely underweight' : 'Underweight';
    }
    if (category == 'overweight') {
      return bmi >= 30 ? 'Obese' : 'Overweight';
    }
    return 'Healthy weight';
  }

  String get _recommendationText {
    if (message != null && message!.isNotEmpty) return message!;
    if (category == 'underweight') {
      return 'Your BMI is ${bmi.toStringAsFixed(1)}, which is below the healthy range. Focus on nutrient-rich foods, regular meals, and balanced snacks.';
    }
    if (category == 'overweight') {
      return 'Your BMI is ${bmi.toStringAsFixed(1)}, which is above the healthy range. Focus on portion control, whole foods, and regular physical activity.';
    }
    return 'Your BMI is ${bmi.toStringAsFixed(1)}, which falls inside the healthy range. Keep up balanced meals and staying active.';
  }

  Color get _accentColor {
    if (category == 'underweight') return AppColors.warning;
    if (category == 'overweight') return AppColors.error;
    return AppColors.primary;
  }

  Color get _surfaceColor {
    if (category == 'underweight') return AppColors.accentContainer;
    if (category == 'overweight') return const Color(0xFFFFEBEE);
    return AppColors.primaryContainer;
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return AppScaffold(
      useGradientHeader: true,
      appBar: AppBar(
        title: const Text('BMI Recommendations'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: AppSpacing.lg.h),
          AppCard(
            color: _surfaceColor,
            elevation: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _statusText,
                  style: AppTypography.sectionTitle(brightness).copyWith(
                    color: _accentColor,
                    fontSize: 22.sp,
                  ),
                ),
                SizedBox(height: AppSpacing.sm.h),
                Text(
                  'BMI ${bmi.toStringAsFixed(1)}',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: _accentColor,
                      ),
                ),
                SizedBox(height: AppSpacing.lg.h),
                Text(
                  _recommendationText,
                  style: AppTypography.sectionSubtitle(brightness),
                ),
              ],
            ),
          ),
          const Spacer(),
          AppButton(
            text: 'View Profile',
            variant: AppButtonVariant.secondary,
            onPressed: () => context.go('/profile'),
          ),
          SizedBox(height: AppSpacing.md.h),
          AppButton(
            text: 'Go to Dashboard',
            onPressed: () => context.go('/home'),
          ),
          SizedBox(height: AppSpacing.xxl.h),
        ],
      ),
    );
  }
}
