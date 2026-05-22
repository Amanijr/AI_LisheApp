import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/app_card.dart';

class MealPlannerDatePicker extends StatefulWidget {
  final DateTime? initialDate;
  final ValueChanged<DateTime>? onDateSelected;

  const MealPlannerDatePicker({
    super.key,
    this.initialDate,
    this.onDateSelected,
  });

  @override
  State<MealPlannerDatePicker> createState() => _MealPlannerDatePickerState();
}

class _MealPlannerDatePickerState extends State<MealPlannerDatePicker> {
  late DateTime _selectedDate;
  late DateTime _focusedDate;
  late List<DateTime> _weekDays;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate ?? DateTime.now();
    _focusedDate = widget.initialDate ?? DateTime.now();
    _updateWeekDays();
  }

  void _updateWeekDays() {
    final firstDayOfWeek = _focusedDate.subtract(
      Duration(days: _focusedDate.weekday - 1),
    );
    _weekDays = List.generate(
      7,
      (index) => firstDayOfWeek.add(Duration(days: index)),
    );
  }

  void _nextWeek() {
    setState(() {
      _focusedDate = _focusedDate.add(const Duration(days: 7));
      _updateWeekDays();
    });
  }

  void _previousWeek() {
    setState(() {
      _focusedDate = _focusedDate.subtract(const Duration(days: 7));
      _updateWeekDays();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w),
      child: AppCard(
        elevation: 0,
        color: AppColors.surfaceVariant.withValues(alpha: 0.5),
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg.w,
          AppSpacing.lg.h,
          AppSpacing.lg.w,
          AppSpacing.md.h,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_getMonthName(_focusedDate.month)} ${_focusedDate.year}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                Row(
                  children: [
                    _buildArrowButton(Icons.chevron_left_rounded, _previousWeek),
                    SizedBox(width: AppSpacing.sm.w),
                    _buildArrowButton(Icons.chevron_right_rounded, _nextWeek),
                  ],
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _weekDays.map((date) {
                final isSelected = DateUtils.isSameDay(date, _selectedDate);
                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedDate = date);
                    widget.onDateSelected?.call(date);
                  },
                  child: SizedBox(
                    width: 44.w,
                    child: Column(
                      children: [
                        Text(
                          _getWeekDayAbbr(date.weekday),
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.textTertiary,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        SizedBox(height: AppSpacing.xs.h),
                        Container(
                          width: 36.w,
                          height: 36.w,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryContainer
                                : Colors.transparent,
                            borderRadius: AppRadius.pillAll,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            date.day.toString().padLeft(2, '0'),
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: isSelected
                                      ? AppColors.onPrimaryContainer
                                      : AppColors.textPrimary,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArrowButton(IconData icon, VoidCallback onTap) {
    return Material(
      color: AppColors.surface,
      borderRadius: AppRadius.pillAll,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.pillAll,
        child: SizedBox(
          width: 36.w,
          height: 36.w,
          child: Icon(icon, color: AppColors.textSecondary, size: 22.sp),
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    return months[month - 1];
  }

  String _getWeekDayAbbr(int weekday) {
    const weekdays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return weekdays[weekday - 1];
  }
}
