import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/section_header.dart';

/// Dashboard block: optional header row + elevated card body.
class DashboardSectionCard extends StatelessWidget {
  final String? title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const DashboardSectionCard({
    super.key,
    this.title,
    this.actionLabel,
    this.onAction,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null)
          SectionHeader(
            title: title!,
            actionLabel: actionLabel,
            onActionTap: onAction,
            padding: EdgeInsets.only(bottom: AppSpacing.md.h),
          ),
        AppCard(
          elevation: 0,
          padding: padding ?? EdgeInsets.all(AppSpacing.lg.w),
          child: child,
        ),
      ],
    );
  }
}
