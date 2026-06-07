import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../routes/app_routes.dart';
import 'ramadan_controller.dart';

class RamadanScreen extends GetView<RamadanController> {
  const RamadanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1A0A00), Color(0xFF2D1505), Color(0xFF1A0A00)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('Ramadan', style: AppTypography.h3.copyWith(color: Colors.white)),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: Get.currentRoute != Routes.HOME,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Obx(() {
            if (controller.isRamadan.value) {
              return _buildActiveRamadan();
            } else {
              return _buildPreviewMode();
            }
          }),
        ),
      ),
    );
  }

  Widget _buildPreviewMode() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 80.h),
        const Icon(Icons.nights_stay, color: AppColors.gold, size: 100),
        SizedBox(height: 32.h),
        Text(
          'Ramadan Mubarak!',
          style: AppTypography.h1.copyWith(color: Colors.white, fontSize: 28.sp),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 16.h),
        Text(
          'Ramadan begins in',
          style: AppTypography.body1.copyWith(color: Colors.white54),
        ),
        SizedBox(height: 24.h),
        Text(
          '45 days',
          style: AppTypography.h1.copyWith(color: AppColors.gold, fontSize: 48.sp),
        ),
        SizedBox(height: 8.h),
        Text(
          'Prepare your heart and soul',
          style: AppTypography.body2.copyWith(color: Colors.white38),
        ),
      ],
    );
  }

  Widget _buildActiveRamadan() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        SizedBox(height: 24.h),
        _buildTodayCard(),
        SizedBox(height: 24.h),
        _buildSehriIftarTracker(),
        SizedBox(height: 24.h),
        _buildQuranGoal(),
        SizedBox(height: 24.h),
        _buildCharityTracker(),
        SizedBox(height: 24.h),
        _buildJournalEntry(),
        if (controller.isLastTenNights.value) ...[
          SizedBox(height: 24.h),
          _buildLastTenNightsBanner(),
        ],
      ],
    );
  }

  Widget _buildHeader() {
    return Center(
      child: Column(
        children: [
          Container(
            width: 80.w,
            height: 80.w,
            decoration: BoxDecoration(
              color: AppColors.gold.withOpacity(0.15),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.gold.withOpacity(0.3)),
            ),
            child: Center(
              child: Icon(Icons.nights_stay, color: AppColors.gold, size: 40.sp),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Ramadan Mubarak',
            style: AppTypography.h2.copyWith(color: AppColors.gold, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayCard() {
    return GlassCard(
      child: Column(
        children: [
          Obx(() => Text(
            'Day ${controller.ramadanDay.value}',
            style: AppTypography.h3.copyWith(color: AppColors.gold),
          )),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTimeColumn('Sehri', controller.sehriTime.value, controller.sehriCountdown),
              Container(width: 1, height: 60.h, color: Colors.white10),
              _buildTimeColumn('Iftar', controller.iftarTime.value, controller.iftarCountdown),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeColumn(String label, String time, Duration countdown) {
    final hours = countdown.inHours;
    final minutes = countdown.inMinutes.remainder(60);
    return Column(
      children: [
        Text(label, style: AppTypography.caption.copyWith(color: Colors.white54)),
        SizedBox(height: 8.h),
        Text(time, style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
        SizedBox(height: 4.h),
        Text(
          '$hours:$minutes',
          style: AppTypography.caption.copyWith(color: AppColors.primary, fontSize: 10.sp),
        ),
      ],
    );
  }

  Widget _buildSehriIftarTracker() {
    return GlassCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTrackerToggle('Sehri', controller.sehriDone.value, controller.logSehri, Icons.wb_sunny),
              Container(width: 1, height: 50.h, color: Colors.white10),
              _buildTrackerToggle('Iftar', controller.iftarDone.value, controller.logIftar, Icons.nights_stay),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrackerToggle(String label, bool isDone, VoidCallback onToggle, IconData icon) {
    return GestureDetector(
      onTap: onToggle,
      child: Column(
        children: [
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              color: isDone ? AppColors.primary.withOpacity(0.2) : Colors.white10,
              shape: BoxShape.circle,
              border: Border.all(
                color: isDone ? AppColors.primary : Colors.white24,
                width: 2,
              ),
            ),
            child: Icon(
              isDone ? Icons.check : icon,
              color: isDone ? AppColors.primary : Colors.white54,
              size: 24.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: AppTypography.caption.copyWith(
              color: isDone ? AppColors.primary : Colors.white54,
              fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuranGoal() {
    return GlassCard(
      child: Obx(() {
        final percent = (controller.quranProgress.value / controller.quranGoal.value).clamp(0.0, 1.0);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.menu_book, color: AppColors.gold, size: 20),
                SizedBox(width: 12.w),
                Text('Quran Goal', style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 16.h),
            LinearPercentIndicator(
              lineHeight: 10.h,
              percent: percent,
              backgroundColor: Colors.white10,
              progressColor: AppColors.gold,
              barRadius: const Radius.circular(5),
              padding: EdgeInsets.zero,
            ),
            SizedBox(height: 8.h),
            Text(
              '${controller.quranProgress.value.toInt()} / ${controller.quranGoal.value.toInt()} pages',
              style: AppTypography.caption.copyWith(color: Colors.white54),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildCharityTracker() {
    return GlassCard(
      child: Obx(() {
        final percent = (controller.charityProgress.value / controller.charityGoal.value).clamp(0.0, 1.0);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.volunteer_activism, color: AppColors.gold, size: 20),
                SizedBox(width: 12.w),
                Text('Charity', style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 16.h),
            LinearPercentIndicator(
              lineHeight: 10.h,
              percent: percent,
              backgroundColor: Colors.white10,
              progressColor: AppColors.primary,
              barRadius: const Radius.circular(5),
              padding: EdgeInsets.zero,
            ),
            SizedBox(height: 8.h),
            Text(
              '\$${controller.charityProgress.value.toStringAsFixed(0)} / \$${controller.charityGoal.value.toStringAsFixed(0)}',
              style: AppTypography.caption.copyWith(color: Colors.white54),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildJournalEntry() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.edit_note, color: AppColors.gold, size: 20),
              SizedBox(width: 12.w),
              Text('Journal', style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 16.h),
          TextField(
            maxLines: 3,
            onChanged: controller.saveJournalEntry,
            style: AppTypography.body2.copyWith(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Write your reflections...',
              hintStyle: AppTypography.body2.copyWith(color: Colors.white24),
              filled: true,
              fillColor: Colors.white.withOpacity(0.05),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLastTenNightsBanner() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3D1505), Color(0xFF6B2D0F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.gold.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.star, color: AppColors.gold, size: 32),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Last 10 Nights',
                  style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Seek Laylatul Qadr',
                  style: AppTypography.caption.copyWith(color: AppColors.goldLight),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
