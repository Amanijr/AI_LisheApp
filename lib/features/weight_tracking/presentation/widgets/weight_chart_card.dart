import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../domain/entities/weight_entry.dart';

class WeightChartCard extends StatelessWidget {
  final AsyncValue<List<WeightEntry>> entriesAsync;

  const WeightChartCard({super.key, required this.entriesAsync});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      elevation: 0,
      padding: EdgeInsets.all(AppSpacing.lg.w),
      child: SizedBox(
        height: 220.h,
        child: entriesAsync.when(
          loading: () => const Center(child: LoadingIndicator()),
          error: (err, _) => Center(
            child: Text(
              'Hitilafu: $err',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          data: (entries) {
            if (entries.length < 2) {
              return const EmptyState(
                icon: Icons.show_chart_rounded,
                title: 'Hakuna grafu bado',
                message: 'Weka angalau vipimo viwili vya uzito kuona mwenendo.',
              );
            }

            final spots = entries.asMap().entries.map((e) {
              return FlSpot(e.key.toDouble(), e.value.weight);
            }).toList();

            final minWeight =
                entries.map((e) => e.weight).reduce((a, b) => a < b ? a : b);
            final maxWeight =
                entries.map((e) => e.weight).reduce((a, b) => a > b ? a : b);

            return LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: AppColors.border,
                    strokeWidth: 0.5,
                  ),
                ),
                titlesData: FlTitlesData(
                  rightTitles:
                      const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles:
                      const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      interval: entries.length > 5
                          ? (entries.length / 5).floorToDouble()
                          : 1,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index >= 0 && index < entries.length) {
                          final date = entries[index].recordedAt;
                          return Text(
                            '${date.day}/${date.month}',
                            style: Theme.of(context).textTheme.labelSmall,
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 36,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toStringAsFixed(0),
                          style: Theme.of(context).textTheme.labelSmall,
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: (entries.length - 1).toDouble(),
                minY: (minWeight - 2).floorToDouble(),
                maxY: (maxWeight + 2).ceilToDouble(),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    curveSmoothness: 0.3,
                    color: AppColors.primary,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: AppColors.primary,
                          strokeWidth: 2,
                          strokeColor: AppColors.surface,
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.primary.withValues(alpha: 0.1),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    tooltipBgColor: AppColors.primary,
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((spot) {
                        final index = spot.x.toInt();
                        final entry = entries[index];
                        return LineTooltipItem(
                          '${entry.weight.toStringAsFixed(1)} kg\n${entry.recordedAt.day}/${entry.recordedAt.month}',
                          const TextStyle(color: Colors.white),
                        );
                      }).toList();
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
