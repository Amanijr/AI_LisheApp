import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/loading_indicator.dart';

class ProgressCardSkeleton extends StatelessWidget {
  final double height;

  const ProgressCardSkeleton({super.key, this.height = 200});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      elevation: 0,
      padding: EdgeInsets.all(AppSpacing.xl.w),
      child: SizedBox(
        height: height.h,
        child: const Center(child: LoadingIndicator(size: 32)),
      ),
    );
  }
}
