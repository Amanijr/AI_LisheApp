import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../auth/domain/entities/user.dart';

/// Premium home shell app bar — brand, notifications, profile shortcut.
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final User? user;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onProfileTap;

  const HomeAppBar({
    super.key,
    this.user,
    this.onNotificationsTap,
    this.onProfileTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final initial = user?.fullName.isNotEmpty == true
        ? user!.fullName.substring(0, 1).toUpperCase()
        : '?';

    return AppBar(
      centerTitle: false,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: AppColors.primaryGradient,
              ),
              borderRadius: AppRadius.smAll,
            ),
            child: Icon(
              Icons.eco_rounded,
              size: 20.sp,
              color: AppColors.textOnPrimary,
            ),
          ),
          SizedBox(width: AppSpacing.sm.w),
          Text(
            'Lishe',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined),
          tooltip: 'Reminders',
          onPressed: onNotificationsTap,
        ),
        Padding(
          padding: EdgeInsets.only(right: AppSpacing.md.w),
          child: GestureDetector(
            onTap: onProfileTap,
            child: CircleAvatar(
              radius: 18.r,
              backgroundColor: AppColors.primaryContainer,
              backgroundImage: user?.profileImage != null
                  ? NetworkImage(user!.profileImage!)
                  : null,
              child: user?.profileImage == null
                  ? Text(
                      initial,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                        fontSize: 14.sp,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
