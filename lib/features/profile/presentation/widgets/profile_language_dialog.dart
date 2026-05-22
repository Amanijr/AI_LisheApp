import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/provides.dart';

/// Language picker dialog — preserves locale provider wiring.
class ProfileLanguageDialog {
  ProfileLanguageDialog._();

  static Future<void> show(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final currentCode = ref.read(localeProvider).languageCode;

    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.language),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.lg),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text(l10n.swahili),
              value: 'sw',
              groupValue: currentCode,
              activeColor: AppColors.primary,
              onChanged: (value) {
                if (value != null) {
                  ref
                      .read(localeProvider.notifier)
                      .setLocale(const Locale('sw', 'TZ'));
                  Navigator.pop(dialogContext);
                }
              },
            ),
            RadioListTile<String>(
              title: Text(l10n.english),
              value: 'en',
              groupValue: currentCode,
              activeColor: AppColors.primary,
              onChanged: (value) {
                if (value != null) {
                  ref
                      .read(localeProvider.notifier)
                      .setLocale(const Locale('en'));
                  Navigator.pop(dialogContext);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
