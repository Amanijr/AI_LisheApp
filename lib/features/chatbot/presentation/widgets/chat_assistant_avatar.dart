import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';

/// AI nutrition assistant avatar for bubbles and typing state.
class ChatAssistantAvatar extends StatelessWidget {
  final double radius;

  const ChatAssistantAvatar({super.key, this.radius = 16});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius.r,
      backgroundColor: AppColors.primaryContainer,
      child: Icon(
        Icons.spa_rounded,
        color: AppColors.primary,
        size: (radius * 0.9).sp,
      ),
    );
  }
}
