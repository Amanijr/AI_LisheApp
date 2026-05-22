import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/section_header.dart';
import '../providers/weight_provider.dart';
import '../widgets/action_plan_card.dart';
import '../widgets/weight_add_form_card.dart';
import '../widgets/weight_chart_card.dart';
import '../widgets/weight_history_tile.dart';
import '../widgets/weight_summary_card.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class WeightProgressScreen extends ConsumerStatefulWidget {
  const WeightProgressScreen({super.key});

  @override
  ConsumerState<WeightProgressScreen> createState() =>
      _WeightProgressScreenState();
}

class _WeightProgressScreenState extends ConsumerState<WeightProgressScreen> {
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _noteController = TextEditingController();
  bool _showAddForm = false;

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _clearForm() {
    _weightController.clear();
    _heightController.clear();
    _noteController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final weightEntriesAsync = ref.watch(weightEntriesProvider);
    final currentWeightAsync = ref.watch(currentWeightProvider);
    final bmiAsync = ref.watch(bmiProvider);
    final authState = ref.watch(authNotifierProvider);
    final user = authState.user;

    return Scaffold(
      backgroundColor:
          AppColors.adaptiveBackground(Theme.of(context).brightness),
      appBar: AppBar(
        title: const Text('Maendeleo ya Uzito'),
        actions: [
          IconButton(
            icon: Icon(_showAddForm ? Icons.close_rounded : Icons.add_rounded),
            onPressed: () {
              setState(() {
                _showAddForm = !_showAddForm;
                if (!_showAddForm) _clearForm();
              });
            },
          ),
        ],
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
            WeightSummaryCard(
              currentWeightAsync: currentWeightAsync,
              bmiAsync: bmiAsync,
              user: user,
            ),
            SizedBox(height: AppSpacing.xxl.h),
            if (_showAddForm) ...[
              WeightAddFormCard(
                weightController: _weightController,
                heightController: _heightController,
                noteController: _noteController,
                onCancel: () {
                  setState(() {
                    _showAddForm = false;
                    _clearForm();
                  });
                },
                onSaved: () {
                  setState(() {
                    _showAddForm = false;
                    _clearForm();
                  });
                  ref.read(addWeightNotifierProvider.notifier).reset();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Uzito umehifadhiwa!'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                },
              ),
              SizedBox(height: AppSpacing.xxl.h),
            ],
            const SectionHeader(
              title: 'Historia ya Uzito',
              padding: EdgeInsets.zero,
            ),
            SizedBox(height: AppSpacing.md.h),
            WeightChartCard(entriesAsync: weightEntriesAsync),
            SizedBox(height: AppSpacing.xxl.h),
            if (user?.targetWeight != null && currentWeightAsync.value != null)
              ActionPlanCard(
                currentWeight: currentWeightAsync.value!.weight,
                targetWeight: user!.targetWeight!,
                height: user.height ?? 165,
                gender: user.gender,
              ),
            if (user?.targetWeight != null && currentWeightAsync.value != null)
              SizedBox(height: AppSpacing.xxl.h),
            const SectionHeader(
              title: 'Rekodi za Uzito',
              padding: EdgeInsets.zero,
            ),
            SizedBox(height: AppSpacing.md.h),
            _buildHistoryList(weightEntriesAsync),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryList(AsyncValue entriesAsync) {
    return entriesAsync.when(
      loading: () => const Center(child: LoadingIndicator(size: 32)),
      error: (err, _) => Text('Hitilafu: $err'),
      data: (entries) {
        if (entries.isEmpty) {
          return const EmptyState(
            icon: Icons.history_rounded,
            title: 'Bado hujaweka rekodi',
            message: 'Gusa + juu kuongeza uzito wako wa kwanza.',
          );
        }

        final reversed = entries.reversed.toList();
        return Column(
          children: List.generate(reversed.length, (index) {
            final entry = reversed[index];
            final previousEntry =
                index < reversed.length - 1 ? reversed[index + 1] : null;
            final change = previousEntry != null
                ? entry.weight - previousEntry.weight
                : null;

            return WeightHistoryTile(
              entry: entry,
              change: change,
            );
          }),
        );
      },
    );
  }
}
