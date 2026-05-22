import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/theme/lishe_theme_extension.dart';
import 'chat_suggestion_chip.dart';

/// Welcome + suggested prompts when the thread has no visible messages.
class ChatEmptyState extends StatelessWidget {
  final void Function(String prompt) onSuggestionTap;

  const ChatEmptyState({super.key, required this.onSuggestionTap});

  static const _suggestions = [
    ('Lishe ya mama mjamzito', 'Lishe ya mama mjamzito'),
    ('Kupunguza uzito', 'Jinsi ya kupunguza uzito'),
    ('Lishe ya watoto', 'Lishe bora kwa watoto'),
    ('Vyakula vya kisukari', 'Vyakula kwa mgonjwa wa kisukari'),
  ];

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final ext = context.lisheTheme;

    return SingleChildScrollView(
      padding: EdgeInsets.all(AppSpacing.xxxl.w),
      child: Column(
        children: [
          Container(
            width: 88.w,
            height: 88.w,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: ext.primaryGradient),
              shape: BoxShape.circle,
              boxShadow: AppColors.softShadow(),
            ),
            child: Icon(
              Icons.chat_bubble_outline_rounded,
              size: 40.sp,
              color: AppColors.textOnPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.xxl.h),
          Text(
            'Msaidizi wa Lishe AI',
            textAlign: TextAlign.center,
            style: AppTypography.sectionTitle(brightness),
          ),
          SizedBox(height: AppSpacing.sm.h),
          Text(
            'Uliza swali lolote kuhusu lishe na afya',
            textAlign: TextAlign.center,
            style: AppTypography.sectionSubtitle(brightness),
          ),
          SizedBox(height: AppSpacing.xxxl.h),
          Wrap(
            spacing: AppSpacing.sm.w,
            runSpacing: AppSpacing.sm.h,
            alignment: WrapAlignment.center,
            children: _suggestions
                .map(
                  (s) => ChatSuggestionChip(
                    label: s.$1,
                    onTap: () => onSuggestionTap(s.$2),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
