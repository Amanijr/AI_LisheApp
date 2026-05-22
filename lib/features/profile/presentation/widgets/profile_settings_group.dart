import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_card.dart';

/// Groups settings tiles inside a single elevated surface.
class ProfileSettingsGroup extends StatelessWidget {
  final List<Widget> children;

  const ProfileSettingsGroup({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();

    final items = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      items.add(children[i]);
      if (i < children.length - 1) {
        items.add(
          Divider(
            height: 1,
            indent: 72.w,
            color: AppColors.border.withValues(alpha: 0.6),
          ),
        );
      }
    }

    return AppCard(
      elevation: 0,
      padding: EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Column(children: items),
    );
  }
}
