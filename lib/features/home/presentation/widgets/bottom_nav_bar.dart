import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_animations.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/lishe_theme_extension.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int)? onTabTapped;

  const BottomNavBar({super.key, required this.currentIndex, this.onTabTapped});

  @override
  Widget build(BuildContext context) {
    final ext = context.lisheTheme;

    return Container(
      decoration: BoxDecoration(
        color: ext.navBarBackground,
        borderRadius: AppRadius.bottomNav,
        boxShadow: ext.cardShadow,
        border: Border(
          top: BorderSide(color: AppColors.border.withValues(alpha: 0.6)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavItem(context, 0, Icons.home_rounded, 'Home', '/home'),
              _buildNavItem(
                context,
                1,
                Icons.restaurant_menu_rounded,
                'Meals',
                '/meal-logging',
              ),
              _buildNavItem(
                context,
                2,
                Icons.chat_bubble_outline_rounded,
                'Chat',
                '/chat',
              ),
              _buildNavItem(
                context,
                3,
                Icons.show_chart_rounded,
                'Progress',
                '/weight-progress',
              ),
              _buildNavItem(
                context,
                4,
                Icons.person_outline_rounded,
                'Profile',
                '/profile',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    int index,
    IconData icon,
    String label,
    String path,
  ) {
    final isSelected = currentIndex == index;
    final scheme = Theme.of(context).colorScheme;

    return Expanded(
      child: InkWell(
        onTap: () {
          if (onTabTapped != null) {
            onTabTapped!(index);
          } else if (currentIndex != index) {
            context.go(path);
          }
        },
        borderRadius: AppRadius.mdAll,
        child: AnimatedContainer(
          duration: AppAnimations.fast,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected ? scheme.primary : AppColors.textTertiary,
                size: index == 3 ? 26 : 24,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: index == 3 ? 11 : 10,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected ? scheme.primary : AppColors.textTertiary,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
