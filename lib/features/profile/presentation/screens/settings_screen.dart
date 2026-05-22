import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../widgets/profile_legal_panel.dart';
import '../widgets/profile_settings_panel.dart';

/// Dedicated settings route — same preferences as profile, focused layout.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor:
          AppColors.adaptiveBackground(Theme.of(context).brightness),
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal.w,
          AppSpacing.lg.h,
          AppSpacing.screenHorizontal.w,
          AppSpacing.huge.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(
              title: l10n.settings,
              subtitle: 'Lugha, mandhari, na arifa',
              padding: EdgeInsets.zero,
            ),
            const ProfileSettingsPanel(),
            SizedBox(height: AppSpacing.xxl.h),
            SectionHeader(
              title: 'Kisheria',
              padding: EdgeInsets.zero,
            ),
            const ProfileLegalPanel(),
          ],
        ),
      ),
    );
  }
}
