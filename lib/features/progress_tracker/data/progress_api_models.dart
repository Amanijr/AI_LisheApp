import '../../../core/network/api_response.dart';

class ProgressSummaryDto {
  final double currentBmi;
  final String bmiCategory;
  final String weightTrend;
  final List<String> topGaps;
  final int streakDays;

  const ProgressSummaryDto({
    required this.currentBmi,
    required this.bmiCategory,
    required this.weightTrend,
    required this.topGaps,
    required this.streakDays,
  });

  factory ProgressSummaryDto.fromJson(Map<String, dynamic> json) =>
      ProgressSummaryDto(
        currentBmi: (json['currentBmi'] as num?)?.toDouble() ?? 0,
        bmiCategory: json['bmiCategory'] as String? ?? '',
        weightTrend: json['weightTrend'] as String? ?? '',
        topGaps: (json['topGaps'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
        streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
      );
}

class DailyValueDto {
  final DateTime date;
  final double value;
  final double target;

  const DailyValueDto({
    required this.date,
    required this.value,
    required this.target,
  });

  factory DailyValueDto.fromJson(Map<String, dynamic> json) => DailyValueDto(
        date: ApiResponse.parseDateTime(json['date']),
        value: (json['value'] as num?)?.toDouble() ?? 0,
        target: (json['target'] as num?)?.toDouble() ?? 0,
      );
}

class DailyBalanceDto {
  final DateTime date;
  final double consumed;
  final double target;
  final double balance;

  const DailyBalanceDto({
    required this.date,
    required this.consumed,
    required this.target,
    required this.balance,
  });

  factory DailyBalanceDto.fromJson(Map<String, dynamic> json) => DailyBalanceDto(
        date: ApiResponse.parseDateTime(json['date']),
        consumed: (json['consumed'] as num?)?.toDouble() ?? 0,
        target: (json['target'] as num?)?.toDouble() ?? 0,
        balance: (json['balance'] as num?)?.toDouble() ?? 0,
      );
}

class CalorieBalanceReportDto {
  final List<DailyBalanceDto> dailyBalances;
  final double avgDeficit;
  final double avgSurplus;
  final int daysTracked;

  const CalorieBalanceReportDto({
    required this.dailyBalances,
    required this.avgDeficit,
    required this.avgSurplus,
    required this.daysTracked,
  });

  factory CalorieBalanceReportDto.fromJson(Map<String, dynamic> json) =>
      CalorieBalanceReportDto(
        dailyBalances: (json['dailyBalances'] as List<dynamic>?)
                ?.map((e) => DailyBalanceDto.fromJson(
                      Map<String, dynamic>.from(e as Map),
                    ))
                .toList() ??
            [],
        avgDeficit: (json['avgDeficit'] as num?)?.toDouble() ?? 0,
        avgSurplus: (json['avgSurplus'] as num?)?.toDouble() ?? 0,
        daysTracked: (json['daysTracked'] as num?)?.toInt() ?? 0,
      );
}

class BmiRecordDto {
  final DateTime date;
  final double bmiValue;
  final double weightKg;
  final double heightCm;

  const BmiRecordDto({
    required this.date,
    required this.bmiValue,
    required this.weightKg,
    required this.heightCm,
  });

  factory BmiRecordDto.fromJson(Map<String, dynamic> json) => BmiRecordDto(
        date: ApiResponse.parseDateTime(json['date']),
        bmiValue: (json['bmiValue'] as num?)?.toDouble() ?? 0,
        weightKg: (json['weightKg'] as num?)?.toDouble() ?? 0,
        heightCm: (json['heightCm'] as num?)?.toDouble() ?? 0,
      );
}

class WaterSummaryDto {
  final DateTime date;
  final int totalMl;
  final int targetMl;
  final double percentageAchieved;

  const WaterSummaryDto({
    required this.date,
    required this.totalMl,
    required this.targetMl,
    required this.percentageAchieved,
  });

  factory WaterSummaryDto.fromJson(Map<String, dynamic> json) => WaterSummaryDto(
        date: ApiResponse.parseDateTime(json['date']),
        totalMl: (json['totalMl'] as num?)?.toInt() ?? 0,
        targetMl: (json['targetMl'] as num?)?.toInt() ?? 2000,
        percentageAchieved:
            (json['percentageAchieved'] as num?)?.toDouble() ?? 0,
      );
}
