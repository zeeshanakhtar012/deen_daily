import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'dart:math' as math;
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../routes/app_routes.dart';
import 'hifz_controller.dart';

class HifzScreen extends GetView<HifzController> {
  const HifzScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Hifz", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != Routes.HOME,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            _buildOverallProgress(),
            SizedBox(height: 24.h),
            _buildStreakAndReview(),
            SizedBox(height: 24.h),
            _buildCurrentSurah(),
            SizedBox(height: 24.h),
            _buildPlansSection(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.startSession(),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildOverallProgress() {
    return Obx(() {
      final percent = controller.overallProgress.value;
      return GlassCard(
        child: Column(
          children: [
            SizedBox(
              width: 160.w,
              height: 160.w,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: Size(160.w, 160.w),
                    painter: _DonutPainter(
                      progress: percent,
                      color: AppColors.gold,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${(percent * 100).toInt()}%",
                        style: AppTypography.h1.copyWith(
                          color: Colors.white,
                          fontSize: 36.sp,
                        ),
                      ),
                      Text(
                        "Memorized",
                        style: AppTypography.caption.copyWith(color: Colors.white54),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              "Quran Memorization",
              style: AppTypography.h3.copyWith(color: Colors.white),
            ),
            SizedBox(height: 4.h),
            Text(
              "Keep going, one ayah at a time!",
              style: AppTypography.body2.copyWith(color: Colors.white54),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStreakAndReview() {
    return Row(
      children: [
        Expanded(
          child: Obx(() => GlassCard(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.local_fire_department, color: AppColors.warning, size: 20),
                    SizedBox(width: 6.w),
                    Text(
                      "${controller.streak.value}",
                      style: AppTypography.h2.copyWith(color: Colors.white),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  "Day Streak",
                  style: AppTypography.caption.copyWith(color: Colors.white54),
                ),
              ],
            ),
          )),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Obx(() => GlassCard(
            child: Column(
              children: [
                Text(
                  "${controller.dailyReviewCount.value}",
                  style: AppTypography.h2.copyWith(color: AppColors.primary),
                ),
                SizedBox(height: 4.h),
                Text(
                  "To Review",
                  style: AppTypography.caption.copyWith(color: Colors.white54),
                ),
              ],
            ),
          )),
        ),
      ],
    );
  }

  Widget _buildCurrentSurah() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.menu_book, color: AppColors.primary, size: 20),
              SizedBox(width: 8.w),
              Text(
                "Current Surah",
                style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Obx(() {
            final activePlans = controller.plans.where((p) => p.memorizedVerses < p.totalVerses).toList();
            if (activePlans.isEmpty) {
              return Text(
                "No active memorization plan",
                style: AppTypography.body2.copyWith(color: Colors.white54),
              );
            }
            final plan = activePlans.first;
            final percent = plan.memorizedVerses / plan.totalVerses;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      plan.surahName,
                      style: AppTypography.h3.copyWith(color: Colors.white),
                    ),
                    Text(
                      "${plan.memorizedVerses}/${plan.totalVerses}",
                      style: AppTypography.caption.copyWith(color: Colors.white38),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                LinearPercentIndicator(
                  lineHeight: 10.h,
                  percent: percent.clamp(0.0, 1.0),
                  backgroundColor: Colors.white10,
                  progressColor: AppColors.gold,
                  barRadius: const Radius.circular(5),
                  padding: EdgeInsets.zero,
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPlansSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Plans", style: AppTypography.h2.copyWith(color: Colors.white)),
        SizedBox(height: 12.h),
        Obx(() {
          if (controller.plans.isEmpty) {
            return GlassCard(
              child: Center(
                child: Text(
                  "No plans yet. Tap + to create one!",
                  style: AppTypography.body2.copyWith(color: Colors.white54),
                ),
              ),
            );
          }
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.plans.length,
            itemBuilder: (context, index) => _buildPlanCard(controller.plans[index]),
          );
        }),
      ],
    );
  }

  Widget _buildPlanCard(MemorizationPlan plan) {
    final percent = plan.totalVerses > 0 ? plan.memorizedVerses / plan.totalVerses : 0.0;
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              color: AppColors.gold.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                plan.surahName.isNotEmpty ? plan.surahName[0] : '?',
                style: AppTypography.h3.copyWith(color: AppColors.gold),
              ),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  plan.surahName,
                  style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 8.h),
                LinearPercentIndicator(
                  lineHeight: 6.h,
                  percent: percent.clamp(0.0, 1.0),
                  backgroundColor: Colors.white10,
                  progressColor: AppColors.gold,
                  barRadius: const Radius.circular(3),
                  padding: EdgeInsets.zero,
                ),
                SizedBox(height: 4.h),
                Text(
                  "${plan.memorizedVerses}/${plan.totalVerses} verses",
                  style: AppTypography.caption.copyWith(color: Colors.white38, fontSize: 10.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final double progress;
  final Color color;

  _DonutPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, paint);

    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress.clamp(0.0, 1.0),
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}


