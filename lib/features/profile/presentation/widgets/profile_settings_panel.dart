import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/routes.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/provides.dart';
import 'profile_language_dialog.dart';
import 'profile_settings_group.dart';
import 'settings_tile.dart';

/// App preferences block (language, theme, notifications).
class ProfileSettingsPanel extends ConsumerWidget {
  const ProfileSettingsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = ref.watch(localeProvider.select((l) => l));
    final themeMode = ref.watch(themeModeProvider.select((m) => m));

    return ProfileSettingsGroup(
      children: [
        SettingsTile(
          icon: Icons.language_rounded,
          title: l10n.language,
          subtitle:
              locale.languageCode == 'sw' ? l10n.swahili : l10n.english,
          onTap: () => ProfileLanguageDialog.show(context, ref),
        ),
        SettingsTile(
          icon: Icons.dark_mode_outlined,
          title: l10n.darkMode,
          showChevron: false,
          trailing: Switch.adaptive(
            value: themeMode == ThemeMode.dark,
            activeColor: AppColors.primary,
            onChanged: (value) {
              ref.read(themeModeProvider.notifier).setThemeMode(
                    value ? ThemeMode.dark : ThemeMode.light,
                  );
            },
          ),
        ),
        SettingsTile(
          icon: Icons.notifications_outlined,
          title: l10n.notifications,
          onTap: () => context.push(Routes.reminders),
        ),
      ],
    );
  }
}
