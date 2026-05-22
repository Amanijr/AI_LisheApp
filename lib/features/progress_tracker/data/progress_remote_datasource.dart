import 'package:dio/dio.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/api_response.dart';
import 'progress_api_models.dart';

class ProgressRemoteDataSource {
  final Dio dio;

  ProgressRemoteDataSource(this.dio);

  Future<ProgressSummaryDto> getProgressSummary() async {
    final response = await dio.get(ApiEndpoints.progressSummary);
    final map = ApiResponse.dataMap(response.data);
    if (map == null) throw const FormatException('Missing progress summary');
    return ProgressSummaryDto.fromJson(map);
  }

  Future<List<BmiRecordDto>> getBmiHistory({int days = 30}) async {
    final response = await dio.get(
      ApiEndpoints.progressBmi,
      queryParameters: {'days': days},
    );
    return ApiResponse.dataList(response.data)
        .map(BmiRecordDto.fromJson)
        .toList();
  }

  Future<List<DailyValueDto>> getNutrientTrend({
    required String nutrient,
    int days = 30,
  }) async {
    final response = await dio.get(
      ApiEndpoints.progressNutrients,
      queryParameters: {'nutrient': nutrient, 'days': days},
    );
    return ApiResponse.dataList(response.data)
        .map(DailyValueDto.fromJson)
        .toList();
  }

  Future<CalorieBalanceReportDto> getCalorieBalance({int days = 7}) async {
    final response = await dio.get(
      ApiEndpoints.progressCalories,
      queryParameters: {'days': days},
    );
    final map = ApiResponse.dataMap(response.data);
    if (map == null) throw const FormatException('Missing calorie balance');
    return CalorieBalanceReportDto.fromJson(map);
  }

  Future<double> getAdherenceScore({int days = 30}) async {
    final response = await dio.get(
      ApiEndpoints.progressAdherence,
      queryParameters: {'days': days},
    );
    final value = ApiResponse.data<num>(response.data);
    return value?.toDouble() ?? 0;
  }

  Future<WaterSummaryDto> getWaterSummary({String? date}) async {
    final response = await dio.get(
      ApiEndpoints.waterSummary,
      queryParameters: date != null ? {'date': date} : null,
    );
    final map = ApiResponse.dataMap(response.data);
    if (map == null) throw const FormatException('Missing water summary');
    return WaterSummaryDto.fromJson(map);
  }
}
