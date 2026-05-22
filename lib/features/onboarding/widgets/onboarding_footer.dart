import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/app_button.dart';

/// Sticky bottom CTA for onboarding steps.
class OnboardingFooter extends StatelessWidget {
  final String enabledLabel;
  final String disabledLabel;
  final bool enabled;
  final bool isLoading;
  final VoidCallback? onPressed;
  final IconData? trailingIcon;

  const OnboardingFooter({
    super.key,
    this.enabledLabel = 'Continue',
    this.disabledLabel = 'Continue',
    required this.enabled,
    this.isLoading = false,
    this.onPressed,
    this.trailingIcon = Icons.arrow_forward_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal.w,
        AppSpacing.lg.h,
        AppSpacing.screenHorizontal.w,
        AppSpacing.lg.h,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: AppColors.divider)),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor(0.04),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: AnimatedOpacity(
          opacity: enabled ? 1 : 0.55,
          duration: const Duration(milliseconds: 200),
          child: AppButton(
            text: enabled ? enabledLabel : disabledLabel,
            onPressed: enabled ? onPressed : null,
            isLoading: isLoading,
            icon: enabled ? trailingIcon : null,
          ),
        ),
      ),
    );
  }
}
