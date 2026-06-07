import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:adhan/adhan.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../services/prayer_time_service.dart';
import '../../../routes/app_routes.dart';
import 'prayer_center_controller.dart';

class PrayerCenterScreen extends GetView<PrayerCenterController> {
  const PrayerCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Prayer Center", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != Routes.HOME,
      ),
      body: Column(
        children: [
          _buildTabs(),
          Expanded(
            child: Obx(() {
              switch (controller.selectedTabIndex.value) {
                case 0:
                  return _buildPrayerTimesTab();
                case 1:
                  return _buildQazaTrackerTab();
                case 2:
                  return _buildSettingsTab();
                default:
                  return _buildPrayerTimesTab();
              }
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Row(
          children: [
            _buildTabItem(0, "Schedule"),
            _buildTabItem(1, "Qaza"),
            _buildTabItem(2, "Settings"),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(int index, String label) {
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.changeTab(index),
        child: Obx(() {
          final isSelected = controller.selectedTabIndex.value == index;
          return Container(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              gradient: isSelected ? AppColors.primaryGradient : null,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Center(
              child: Text(
                label,
                style: AppTypography.button.copyWith(
                  color: isSelected ? Colors.white : Colors.white38,
                  fontSize: 13.sp,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPrayerTimesTab() {
    final prayerTimes = Get.find<PrayerTimeService>().prayerTimes.value;
    if (prayerTimes == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final prayers = [
      {"name": "Fajr", "time": prayerTimes.fajr, "color": AppColors.fajrColor},
      {"name": "Sunrise", "time": prayerTimes.sunrise, "color": Colors.orange},
      {"name": "Dhuhr", "time": prayerTimes.dhuhr, "color": AppColors.dhuhrColor},
      {"name": "Asr", "time": prayerTimes.asr, "color": AppColors.asrColor},
      {"name": "Maghrib", "time": prayerTimes.maghrib, "color": AppColors.maghribColor},
      {"name": "Isha", "time": prayerTimes.isha, "color": AppColors.ishaColor},
    ];

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      itemCount: prayers.length,
      itemBuilder: (context, index) {
        final prayer = prayers[index];
        final name = prayer['name'] as String;
        final time = prayer['time'] as DateTime;
        final color = prayer['color'] as Color;
        
        return _buildPrayerRow(name, time, color);
      },
    );
  }

  Widget _buildPrayerRow(String name, DateTime time, Color color) {
    return Obx(() {
      final isCompleted = controller.isPrayerCompleted(name);
      return Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: isCompleted 
            ? Border.all(color: AppColors.primary.withOpacity(0.3))
            : Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTypography.body1.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    DateFormat.jm().format(time),
                    style: AppTypography.caption.copyWith(color: Colors.white38),
                  ),
                ],
              ),
            ),
            if (name != "Sunrise")
              IconButton(
                icon: Icon(
                  isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: isCompleted ? AppColors.primary : Colors.white10,
                ),
                onPressed: () => controller.togglePrayer(name),
              ),
          ],
        ),
      );
    });
  }

  Widget _buildQazaTrackerTab() {
    final prayers = ["Fajr", "Dhuhr", "Asr", "Maghrib", "Isha"];
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      children: [
        _buildTotalQazaHeader(),
        SizedBox(height: 24.h),
        ...prayers.map((p) => _buildQazaItem(p)).toList(),
      ],
    );
  }

  Widget _buildTotalQazaHeader() {
    return GlassCard(
      child: Column(
        children: [
          Text(
            "Total Qaza Prayers",
            style: AppTypography.caption.copyWith(color: Colors.white70),
          ),
          SizedBox(height: 8.h),
          Obx(() {
            final total = controller.qazaCounts.values.fold(0, (sum, val) => sum + val);
            return Text(
              total.toString(),
              style: AppTypography.h1.copyWith(color: Colors.white, fontSize: 40.sp),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildQazaItem(String prayerName) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              prayerName,
              style: AppTypography.body1.copyWith(color: Colors.white),
            ),
          ),
          IconButton(
            onPressed: () => controller.updateQaza(prayerName, -1),
            icon: const Icon(Icons.remove_circle_outline, color: Colors.white38),
          ),
          Obx(() => Text(
                controller.qazaCounts[prayerName]?.toString() ?? "0",
                style: AppTypography.h3.copyWith(color: Colors.white),
              )),
          IconButton(
            onPressed: () => controller.updateQaza(prayerName, 1),
            icon: const Icon(Icons.add_circle_outline, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTab() {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      children: [
        _buildSettingsItem("Calculation Method", "Muslim World League", Icons.calculate_outlined),
        _buildSettingsItem("Asr Madhab", "Hanafi", Icons.g_translate_outlined),
        _buildSettingsItem("Adhan Sound", "Makkah", Icons.notifications_active_outlined),
        _buildSettingsItem("Location", "Detect Automatically", Icons.location_on_outlined),
      ],
    );
  }

  Widget _buildSettingsItem(String title, String value, IconData icon) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white38, size: 24),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.body2.copyWith(color: Colors.white)),
                Text(value, style: AppTypography.caption.copyWith(color: AppColors.primary)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.white10),
        ],
      ),
    );
  }
}
