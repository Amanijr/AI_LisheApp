import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';
import 'profile_settings_group.dart';
import 'settings_tile.dart';

/// Legal and about links.
class ProfileLegalPanel extends StatelessWidget {
  const ProfileLegalPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ProfileSettingsGroup(
      children: [
        SettingsTile(
          icon: Icons.privacy_tip_outlined,
          title: l10n.privacyPolicy,
          onTap: () {},
        ),
        SettingsTile(
          icon: Icons.description_outlined,
          title: l10n.termsOfService,
          onTap: () {},
        ),
        SettingsTile(
          icon: Icons.info_outline_rounded,
          title: l10n.about,
          subtitle: '${l10n.version} 1.0.0',
          onTap: () {},
        ),
      ],
    );
  }
}
