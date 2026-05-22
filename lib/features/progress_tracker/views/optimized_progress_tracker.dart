import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/network/api_client_provider.dart';
import '../../../core/services/lazy_loading_service.dart';
import '../../../core/services/cache_service.dart';
import '../../../core/widgets/loading_state.dart';
import '../data/progress_api_mapper.dart';
import '../data/progress_api_models.dart';
import '../data/progress_remote_datasource.dart';
import '../models/progress_models.dart';
import '../widgets/progress_card_skeleton.dart';
import '../widgets/progress_nutrition_summary_card.dart';
import '../widgets/progress_retry_card.dart';
import '../widgets/progress_streak_goal_card.dart';
import '../widgets/progress_weekly_hero_card.dart';

/// Optimized progress tracker view with lazy loading and caching
class OptimizedProgressTrackerView extends ConsumerStatefulWidget {
  const OptimizedProgressTrackerView({super.key});

  @override
  ConsumerState<OptimizedProgressTrackerView> createState() =>
      _OptimizedProgressTrackerViewState();
}

class _OptimizedProgressTrackerViewState
    extends ConsumerState<OptimizedProgressTrackerView>
    with AutomaticKeepAliveClientMixin {
  bool _isInitialized = false;
  final CacheService _cacheService = CacheService();

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _initializeView();
  }

  Future<void> _initializeView() async {
    if (_isInitialized) return;

    try {
      final lazyLoadingService = ref.read(lazyLoadingServiceProvider);
      await lazyLoadingService.loadFeature('progress_tracker');
      await _preloadCriticalData();

      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      debugPrint('Error initializing progress tracker: $e');
    }
  }

  Future<void> _preloadCriticalData() async {
    try {
      final cachedProgressData = await _cacheService.get('progress_data');
      final cachedNutritionData = await _cacheService.get('nutrition_data');

      if (cachedProgressData == null || cachedNutritionData == null) {
        await _loadAndCacheData();
      }
    } catch (e) {
      debugPrint('Error preloading data: $e');
    }
  }

  Future<void> _loadAndCacheData() async {
    try {
      final progressData = await _fetchProgressData();
      final nutritionData = await _fetchNutritionData();

      await _cacheService.set('progress_data', progressData.toJson(),
          expiration: const Duration(hours: 1));
      await _cacheService.set('nutrition_data', nutritionData.toJson(),
          expiration: const Duration(hours: 1));
    } catch (e) {
      debugPrint('Error loading and caching data: $e');
    }
  }

  Future<ProgressData> _fetchProgressData() async {
    try {
      final remote = ProgressRemoteDataSource(ref.read(dioClientProvider));
      final summary = await remote.getProgressSummary();
      final calories = await remote.getCalorieBalance(days: 7);
      final proteinTrend =
          await remote.getNutrientTrend(nutrient: 'protein', days: 7);
      final bmiHistory = await remote.getBmiHistory(days: 30);
      final adherence = await remote.getAdherenceScore(days: 30);
      return ProgressApiMapper.toProgressData(
        summary: summary,
        calories: calories,
        proteinTrend: proteinTrend,
        bmiHistory: bmiHistory,
        adherence: adherence,
      );
    } catch (e) {
      debugPrint('Progress API unavailable, using fallback: $e');
      return _fallbackProgressData();
    }
  }

  Future<NutritionData> _fetchNutritionData() async {
    try {
      final remote = ProgressRemoteDataSource(ref.read(dioClientProvider));
      final calories = await remote.getCalorieBalance(days: 7);
      final adherence = await remote.getAdherenceScore(days: 30);
      WaterSummaryDto? water;
      try {
        water = await remote.getWaterSummary();
      } catch (_) {}
      return ProgressApiMapper.toNutritionData(
        calories: calories,
        water: water,
        adherence: adherence,
      );
    } catch (e) {
      debugPrint('Nutrition API unavailable, using fallback: $e');
      return _fallbackNutritionData();
    }
  }

  ProgressData _fallbackProgressData() {
    return ProgressData(
      calorieData: [],
      proteinData: [],
      weightData: [],
      weeklyMealsLogged: 21,
      weeklyProtein: 420,
      weeklyProgress: 0.85,
      lastUpdated: DateTime.now().subtract(const Duration(days: 1)),
      streak: 3,
      goalProgress: 0.7,
    );
  }

  NutritionData _fallbackNutritionData() {
    return NutritionData(
      proteinPercentage: 15.0,
      carbsPercentage: 45.0,
      fatsPercentage: 30.0,
      fiberPercentage: 10.0,
      vitaminsPercentage: 80.0,
      weeklyCalories: 12850,
      recommendedCalories: 14000,
      carbs: 1750,
      protein: 420,
      fats: 490,
      water: 8.4,
      nutritionScore: 8,
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (!_isInitialized) {
      return Scaffold(
        backgroundColor:
            AppColors.adaptiveBackground(Theme.of(context).brightness),
        appBar: AppBar(title: const Text('Maendeleo')),
        body: const LoadingState(
          message: 'Inapakia data ya maendeleo...',
        ),
      );
    }

    return Scaffold(
      backgroundColor:
          AppColors.adaptiveBackground(Theme.of(context).brightness),
      appBar: AppBar(
        title: const Text('Maendeleo'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Arifa zinakuja hivi karibuni!'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _refreshData,
          ),
        ],
      ),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: _refreshData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            AppSpacing.screenHorizontal.w,
            AppSpacing.lg.h,
            AppSpacing.screenHorizontal.w,
            AppSpacing.huge.h,
          ),
          child: Column(
            children: [
              _buildWeeklyProgressCard(),
              SizedBox(height: AppSpacing.xxl.h),
              _buildNutritionSummaryCard(),
              SizedBox(height: AppSpacing.xxl.h),
              _buildKeepItUpSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeeklyProgressCard() {
    return FutureBuilder<ProgressData>(
      future: _getProgressData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const ProgressCardSkeleton(height: 180);
        }

        if (snapshot.hasError) {
          return ProgressRetryCard(
            message: 'Imeshindwa kupakia data ya maendeleo',
            onRetry: _refreshData,
          );
        }

        final progressData = snapshot.data!;
        return ProgressWeeklyHeroCard(
          data: progressData,
          lastUpdatedLabel: _formatLastUpdated(progressData.lastUpdated),
        );
      },
    );
  }

  Widget _buildNutritionSummaryCard() {
    return FutureBuilder<NutritionData>(
      future: _getNutritionData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const ProgressCardSkeleton(height: 280);
        }

        if (snapshot.hasError) {
          return ProgressRetryCard(
            message: 'Imeshindwa kupakia muhtasari wa lishe',
            onRetry: _refreshData,
          );
        }

        return ProgressNutritionSummaryCard(data: snapshot.data!);
      },
    );
  }

  Widget _buildKeepItUpSection() {
    return FutureBuilder<ProgressData>(
      future: _getProgressData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const ProgressCardSkeleton(height: 220);
        }

        if (snapshot.hasError) {
          return ProgressRetryCard(
            message: 'Imeshindwa kupakia mfululizo',
            onRetry: _refreshData,
          );
        }

        return ProgressStreakGoalCard(data: snapshot.data!);
      },
    );
  }

  Future<ProgressData> _getProgressData() async {
    try {
      final cachedData = await _cacheService.get('progress_data');
      if (cachedData != null) {
        return ProgressData.fromJson(cachedData);
      }

      final data = await _fetchProgressData();
      await _cacheService.set('progress_data', data.toJson(),
          expiration: const Duration(hours: 1));
      return data;
    } catch (e) {
      debugPrint('Error getting progress data: $e');
      rethrow;
    }
  }

  Future<NutritionData> _getNutritionData() async {
    try {
      final cachedData = await _cacheService.get('nutrition_data');
      if (cachedData != null) {
        return NutritionData.fromJson(cachedData);
      }

      final data = await _fetchNutritionData();
      await _cacheService.set('nutrition_data', data.toJson(),
          expiration: const Duration(hours: 1));
      return data;
    } catch (e) {
      debugPrint('Error getting nutrition data: $e');
      rethrow;
    }
  }

  Future<void> _refreshData() async {
    try {
      await _cacheService.remove('progress_data');
      await _cacheService.remove('nutrition_data');
      await _loadAndCacheData();

      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      debugPrint('Error refreshing data: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Imeshindwa kusasisha: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  String _formatLastUpdated(DateTime lastUpdated) {
    final now = DateTime.now();
    final difference = now.difference(lastUpdated);

    if (difference.inDays > 0) {
      return 'siku ${difference.inDays} zilizopita';
    } else if (difference.inHours > 0) {
      return 'saa ${difference.inHours} zilizopita';
    } else if (difference.inMinutes > 0) {
      return 'dakika ${difference.inMinutes} zilizopita';
    } else {
      return 'sasa hivi';
    }
  }
}
