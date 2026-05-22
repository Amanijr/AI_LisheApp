import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../domain/entities/chat_message.dart';
import 'chat_assistant_avatar.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    if (message.id == 'typing') {
      return const SizedBox.shrink();
    }

    final isUser = message.isUser;
    final isAdvisory = !isUser && message.content.startsWith('⚕️');

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.xs.h),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            const ChatAssistantAvatar(),
            SizedBox(width: AppSpacing.sm.w),
          ],
          Flexible(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.lg.w,
                vertical: AppSpacing.md.h,
              ),
              decoration: BoxDecoration(
                color: _bubbleColor(isUser, isAdvisory),
                borderRadius: BorderRadius.only(
                  topLeft: AppRadius.lgAll.topLeft,
                  topRight: AppRadius.lgAll.topRight,
                  bottomLeft: Radius.circular(isUser ? 20.r : 6.r),
                  bottomRight: Radius.circular(isUser ? 6.r : 20.r),
                ),
                border: isAdvisory
                    ? Border.all(
                        color: AppColors.warning.withValues(alpha: 0.4),
                      )
                    : null,
                boxShadow: isUser
                    ? null
                    : [
                        BoxShadow(
                          color: AppColors.shadowColor(0.03),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.content,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isUser
                              ? AppColors.textOnPrimary
                              : AppColors.textPrimary,
                          height: 1.45,
                        ),
                  ),
                  SizedBox(height: AppSpacing.xs.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatTime(message.timestamp),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: isUser
                                  ? AppColors.textOnPrimary
                                      .withValues(alpha: 0.75)
                                  : AppColors.textTertiary,
                            ),
                      ),
                      if (isUser) ...[
                        SizedBox(width: AppSpacing.xs.w),
                        Icon(
                          _statusIcon(message.status),
                          size: 12.sp,
                          color: AppColors.textOnPrimary
                              .withValues(alpha: 0.75),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isUser) ...[
            SizedBox(width: AppSpacing.sm.w),
            CircleAvatar(
              radius: 16.r,
              backgroundColor: AppColors.secondaryContainer,
              child: Icon(
                Icons.person_rounded,
                color: AppColors.secondary,
                size: 18.sp,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Color _bubbleColor(bool isUser, bool isAdvisory) {
    if (isUser) return AppColors.primary;
    if (isAdvisory) return AppColors.accentContainer;
    return AppColors.surface;
  }

  IconData _statusIcon(MessageStatus status) {
    switch (status) {
      case MessageStatus.sent:
        return Icons.done_all_rounded;
      case MessageStatus.error:
        return Icons.error_outline_rounded;
      case MessageStatus.sending:
        return Icons.schedule_rounded;
    }
  }

  String _formatTime(DateTime time) {
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }
}
