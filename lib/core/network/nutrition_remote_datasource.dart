import 'package:dio/dio.dart';
import 'api_endpoints.dart';
import 'api_response.dart';

class MealTextAnalysisResult {
  final String mealDescription;
  final double totalKcal;
  final double totalProtein;
  final double totalCarbs;
  final double totalFat;
  final String summarySw;

  const MealTextAnalysisResult({
    required this.mealDescription,
    required this.totalKcal,
    required this.totalProtein,
    required this.totalCarbs,
    required this.totalFat,
    required this.summarySw,
  });

  factory MealTextAnalysisResult.fromJson(Map<String, dynamic> json) {
    final nutrients = json['nutrients'] as Map<String, dynamic>? ?? {};
    return MealTextAnalysisResult(
      mealDescription: ApiResponse.pickString(
            json,
            'mealDescription',
            'meal_description',
          ) ??
          '',
      totalKcal: ApiResponse.pickDouble(nutrients, 'totalKcal', 'total_kcal'),
      totalProtein:
          ApiResponse.pickDouble(nutrients, 'totalProtein', 'total_protein'),
      totalCarbs: ApiResponse.pickDouble(nutrients, 'totalCarbs', 'total_carbs'),
      totalFat: ApiResponse.pickDouble(nutrients, 'totalFat', 'total_fat'),
      summarySw: ApiResponse.pickString(json, 'summarySw', 'summary_sw') ?? '',
    );
  }
}

class NutritionRemoteDataSource {
  final Dio dio;

  NutritionRemoteDataSource(this.dio);

  Future<MealTextAnalysisResult> analyzeMealText(String description) async {
    final response = await dio.post(
      ApiEndpoints.nutritionAnalyze,
      data: {'meal_description': description},
    );
    final map = ApiResponse.dataMap(response.data);
    if (map == null) {
      throw const FormatException('Missing meal analysis response');
    }
    return MealTextAnalysisResult.fromJson(map);
  }
}
