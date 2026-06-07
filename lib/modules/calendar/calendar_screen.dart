import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../routes/app_routes.dart';
import 'calendar_controller.dart';

class CalendarScreen extends GetView<CalendarController> {
  const CalendarScreen({super.key});

  static const List<String> dayHeaders = ['Sat', 'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Obx(() => Text(
          "${_monthName(controller.currentMonth.value)} ${controller.currentYear.value}",
          style: AppTypography.h3.copyWith(color: Colors.white),
        )),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != Routes.HOME,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.chevron_left, color: Colors.white),
            onPressed: controller.prevMonth,
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right, color: Colors.white),
            onPressed: controller.nextMonth,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildDayHeaders(),
          Expanded(child: _buildCalendarGrid()),
          _buildSelectedDateEvents(),
        ],
      ),
    );
  }

  Widget _buildDayHeaders() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        children: dayHeaders.map((day) => Expanded(
          child: Center(
            child: Text(
              day,
              style: AppTypography.caption.copyWith(color: Colors.white38),
            ),
          ),
        )).toList(),
      ),
    );
  }

  Widget _buildCalendarGrid() {
    return Obx(() {
      final daysInMonth = _daysInMonth(controller.currentMonth.value, controller.currentYear.value);
      final firstDayOfWeek = DateTime(controller.currentYear.value, controller.currentMonth.value, 1).weekday;
      final startOffset = (firstDayOfWeek + 1) % 7;
      final totalCells = startOffset + daysInMonth;
      final rows = (totalCells / 7).ceil();

      return GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          childAspectRatio: 0.9,
          mainAxisSpacing: 4.h,
          crossAxisSpacing: 4.w,
        ),
        itemCount: rows * 7,
        itemBuilder: (context, index) {
          final day = index - startOffset + 1;
          if (index < startOffset || day > daysInMonth) {
            return const SizedBox.shrink();
          }
          final date = DateTime(controller.currentYear.value, controller.currentMonth.value, day);
          final isToday = _isSameDay(date, DateTime.now());
          final isSelected = _isSameDay(date, controller.selectedDate.value);
          final dayEvents = controller.events.where((e) => _isSameDay(e.date, date)).toList();

          return GestureDetector(
            onTap: () => controller.selectDate(date),
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withOpacity(0.3) : null,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: isSelected
                    ? Border.all(color: AppColors.primary, width: 1.5)
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    day.toString(),
                    style: AppTypography.body2.copyWith(
                      color: isToday ? AppColors.primary : Colors.white,
                      fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    _hijriDay(date),
                    style: AppTypography.caption.copyWith(
                      color: Colors.white38,
                      fontSize: 8.sp,
                    ),
                  ),
                  if (dayEvents.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: 2.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: dayEvents.take(3).map((e) => Container(
                          width: 4,
                          height: 4,
                          margin: EdgeInsets.symmetric(horizontal: 1),
                          decoration: BoxDecoration(
                            color: _eventColor(e.color),
                            shape: BoxShape.circle,
                          ),
                        )).toList(),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      );
    });
  }

  Widget _buildSelectedDateEvents() {
    return Obx(() {
      final dateEvents = controller.events.where(
        (e) => _isSameDay(e.date, controller.selectedDate.value),
      ).toList();

      if (dateEvents.isEmpty) {
        return const SizedBox.shrink();
      }

      return Container(
        height: 160.h,
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Text(
                "Events",
                style: AppTypography.body1.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: dateEvents.length,
                itemBuilder: (context, index) {
                  final event = dateEvents[index];
                  return GlassCard(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      children: [
                        Container(
                          width: 4,
                          height: 40,
                          decoration: BoxDecoration(
                            color: _eventColor(event.color),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              event.title,
                              style: AppTypography.body2.copyWith(color: Colors.white),
                            ),
                            if (event.description != null)
                              Text(
                                event.description!,
                                style: AppTypography.caption.copyWith(color: Colors.white54),
                              ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    });
  }

  Color _eventColor(ColorType type) {
    switch (type) {
      case ColorType.red: return AppColors.error;
      case ColorType.green: return AppColors.success;
      case ColorType.gold: return AppColors.gold;
      case ColorType.blue: return AppColors.info;
      case ColorType.orange: return AppColors.warning;
    }
  }

  String _monthName(int month) {
    const months = ['January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'];
    return months[month - 1];
  }

  int _daysInMonth(int month, int year) {
    return DateTime(year, month + 1, 0).day;
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  String _hijriDay(DateTime date) {
    // Placeholder: would use a Hijri conversion package
    return '${date.day}';
  }
}


