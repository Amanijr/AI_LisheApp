import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_cohort_card.dart';
import '../widgets/auth_screen_shell.dart';

class CohortSelectionScreen extends ConsumerStatefulWidget {
  const CohortSelectionScreen({super.key});

  @override
  ConsumerState<CohortSelectionScreen> createState() =>
      _CohortSelectionScreenState();
}

class _CohortSelectionScreenState extends ConsumerState<CohortSelectionScreen> {
  String? _selectedCohort;

  final List<Map<String, dynamic>> _cohorts = [
    {
      'id': 'mothers_children',
      'title': 'Akina Mama na Watoto',
      'description':
          'Kwa wanawake wajawazito, wanaonyonyesha, na watoto chini ya miaka 5',
      'icon': Icons.family_restroom_rounded,
    },
    {
      'id': 'adolescents',
      'title': 'Vijana',
      'description': 'Kwa vijana na vijana wachanga wenye umri wa miaka 10-19',
      'icon': Icons.school_rounded,
    },
    {
      'id': 'ncd',
      'title': 'Magonjwa Yasiyoambukiza',
      'description': 'Kwa wanaoishi na kisukari, shinikizo la damu, n.k.',
      'icon': Icons.health_and_safety_rounded,
    },
    {
      'id': 'malnutrition',
      'title': 'Utapiamlo',
      'description': 'Kwa wenye upungufu wa uzito au virutubisho',
      'icon': Icons.monitor_weight_rounded,
    },
    {
      'id': 'school_students',
      'title': 'Wanafunzi wa Shule',
      'description': 'Kwa wanafunzi wa shule za msingi na sekondari',
      'icon': Icons.menu_book_rounded,
    },
    {
      'id': 'university_students',
      'title': 'Wanafunzi wa Vyuo Vikuu',
      'description': 'Kwa wanafunzi wa vyuo vikuu na vijana wazima',
      'icon': Icons.school_outlined,
    },
  ];

  Future<void> _handleContinue() async {
    if (_selectedCohort == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tafadhali chagua kundi lako la lishe'),
        ),
      );
      return;
    }

    final authNotifier = ref.read(authNotifierProvider.notifier);
    await authNotifier.updateCohort(_selectedCohort!);

    if (mounted) {
      context.go(Routes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final authState = ref.watch(authNotifierProvider);
    final brightness = Theme.of(context).brightness;

    return AuthScreenShell(
      bottomBar: SafeArea(
        minimum: EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal.w,
          AppSpacing.md.h,
          AppSpacing.screenHorizontal.w,
          AppSpacing.lg.h,
        ),
        child: AppButton(
          text: 'Endelea',
          onPressed: _selectedCohort != null ? _handleContinue : null,
          isLoading: authState.isLoading,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppSpacing.lg.h),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.selectCohort,
                      style: AppTypography.sectionTitle(brightness).copyWith(
                        fontSize: 24.sp,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(height: AppSpacing.sm.h),
                    Text(
                      l10n.cohortDescription,
                      style: AppTypography.sectionSubtitle(brightness),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => context.go(Routes.home),
                child: Text(
                  l10n.skip,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xxl.h),
          SectionHeader(
            title: 'Chagua kundi lako',
            subtitle: 'Tutaboresha mapendekezo kulingana na mahitaji yako',
            padding: EdgeInsets.zero,
          ),
          SizedBox(height: AppSpacing.md.h),
          ..._cohorts.map((cohort) {
            final id = cohort['id'] as String;
            return AuthCohortCard(
              title: cohort['title'] as String,
              description: cohort['description'] as String,
              icon: cohort['icon'] as IconData,
              isSelected: _selectedCohort == id,
              onTap: () => setState(() => _selectedCohort = id),
            );
          }),
          SizedBox(height: AppSpacing.section.h),
        ],
      ),
    );
  }
}
