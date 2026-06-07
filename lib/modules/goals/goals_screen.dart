import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/glass_card.dart';
import 'goals_controller.dart';

class GoalsScreen extends GetView<GoalsController> {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Goals & Achievements", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Daily Goals", style: AppTypography.h2.copyWith(color: Colors.white)),
            SizedBox(height: 16.h),
            _buildDailyGoals(),
            SizedBox(height: 40.h),
            Text("Achievements", style: AppTypography.h2.copyWith(color: Colors.white)),
            SizedBox(height: 16.h),
            _buildAchievementsList(),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyGoals() {
    return Column(
      children: [
        Obx(() => _buildGoalCard(
          title: "Quran Reading",
          progress: controller.quranReadingProgress.value,
          total: controller.quranReadingGoal.value,
          unit: "mins",
          color: AppColors.dhuhrColor,
          icon: Icons.menu_book,
        )),
        SizedBox(height: 16.h),
        Obx(() => _buildGoalCard(
          title: "Daily Dhikr",
          progress: controller.dhikrProgress.value,
          total: controller.dhikrGoal.value,
          unit: "times",
          color: AppColors.ishaColor,
          icon: Icons.fingerprint,
        )),
      ],
    );
  }

  Widget _buildGoalCard({
    required String title,
    required int progress,
    required int total,
    required String unit,
    required Color color,
    required IconData icon,
  }) {
    double percent = (progress / total).clamp(0.0, 1.0);
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color.withOpacity(0.2), shape: BoxShape.circle),
                child: Icon(icon, color: color, size: 20),
              ),
              SizedBox(width: 12.w),
              Text(title, style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
              const Spacer(),
              Text("$progress / $total $unit", style: AppTypography.caption.copyWith(color: Colors.white70)),
            ],
          ),
          SizedBox(height: 16.h),
          LinearPercentIndicator(
            lineHeight: 8.h,
            percent: percent,
            backgroundColor: Colors.white10,
            progressColor: color,
            barRadius: const Radius.circular(4),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsList() {
    return Obx(() {
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.achievements.length,
        itemBuilder: (context, index) {
          final achievement = controller.achievements[index];
          return _buildAchievementCard(achievement);
        },
      );
    });
  }

  Widget _buildAchievementCard(AchievementModel achievement) {
    double percent = (achievement.progress / achievement.total).clamp(0.0, 1.0);
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: achievement.isUnlocked ? AppColors.gold.withOpacity(0.5) : Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            width: 60.w,
            height: 60.w,
            decoration: BoxDecoration(
              color: achievement.isUnlocked ? AppColors.gold.withOpacity(0.2) : Colors.white10,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(achievement.icon, style: TextStyle(fontSize: 28.sp)),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement.title,
                  style: AppTypography.body1.copyWith(
                    color: achievement.isUnlocked ? AppColors.gold : Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  achievement.description,
                  style: AppTypography.caption.copyWith(color: Colors.white70),
                ),
                SizedBox(height: 12.h),
                if (!achievement.isUnlocked)
                  Row(
                    children: [
                      Expanded(
                        child: LinearPercentIndicator(
                          lineHeight: 4.h,
                          percent: percent,
                          backgroundColor: Colors.white10,
                          progressColor: AppColors.primary,
                          barRadius: const Radius.circular(2),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        "${achievement.progress}/${achievement.total}",
                        style: AppTypography.caption.copyWith(color: Colors.white38, fontSize: 10.sp),
                      ),
                    ],
                  )
                else
                  Text("Unlocked!", style: AppTypography.caption.copyWith(color: AppColors.gold, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
