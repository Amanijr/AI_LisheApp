import 'package:flutter/material.dart';
import '../constants/app_animations.dart';
import '../constants/app_radius.dart';
import '../constants/app_spacing.dart';
import '../theme/lishe_theme_extension.dart';

/// Premium floating-style bottom navigation — inject alongside existing nav.
class StyledBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<StyledNavItem> items;

  const StyledBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final ext = context.lisheTheme;
    final scheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: ext.navBarBackground,
        borderRadius: AppRadius.bottomNav,
        boxShadow: ext.cardShadow,
        border: Border.all(
          color: scheme.outline.withValues(alpha: 0.4),
          width: 0.5,
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final selected = index == currentIndex;
              return _NavTile(
                item: item,
                selected: selected,
                onTap: () => onTap(index),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class StyledNavItem {
  final IconData icon;
  final IconData? activeIcon;
  final String label;

  const StyledNavItem({
    required this.icon,
    required this.label,
    this.activeIcon,
  });
}

class _NavTile extends StatelessWidget {
  final StyledNavItem item;
  final bool selected;
  final VoidCallback onTap;

  const _NavTile({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.mdAll,
        child: AnimatedContainer(
          duration: AppAnimations.fast,
          curve: AppAnimations.standard,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                scale: selected ? 1.05 : 1,
                duration: AppAnimations.fast,
                child: Icon(
                  selected ? (item.activeIcon ?? item.icon) : item.icon,
                  size: 24,
                  color: selected
                      ? scheme.primary
                      : scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              AnimatedDefaultTextStyle(
                duration: AppAnimations.fast,
                style: Theme.of(context).textTheme.labelSmall!.copyWith(
                      color: selected
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                      fontWeight:
                          selected ? FontWeight.w600 : FontWeight.w500,
                    ),
                child: Text(item.label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
