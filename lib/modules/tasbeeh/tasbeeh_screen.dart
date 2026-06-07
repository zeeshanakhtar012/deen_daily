import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:math' as math;
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../routes/app_routes.dart';
import 'tasbeeh_controller.dart';

class TasbeehScreen extends GetView<TasbeehController> {
  const TasbeehScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Tasbeeh Counter", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != Routes.HOME,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white38),
            onPressed: controller.reset,
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 40.h),
          Obx(() => Text(
            controller.selectedDhikr.value,
            style: AppTypography.h2.copyWith(color: Colors.white),
          )),
          const Spacer(),
          _buildCounterButton(),
          const Spacer(),
          _buildDhikrSelector(),
          SizedBox(height: 40.h),
        ],
      ),
    );
  }

  Widget _buildCounterButton() {
    return GestureDetector(
      onTap: controller.increment,
      child: Center(
        child: SizedBox(
          width: 240.w,
          height: 240.w,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Progress Arc
              Obx(() => CustomPaint(
                size: Size(240.w, 240.w),
                painter: ProgressPainter(
                  progress: controller.count.value / controller.target.value,
                  color: AppColors.primary,
                ),
              )),
              // Inner Button
              Container(
                width: 180.w,
                height: 180.w,
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.2),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: Center(
                  child: Obx(() => Text(
                    controller.count.value.toString(),
                    style: AppTypography.h1.copyWith(color: Colors.white, fontSize: 48.sp),
                  )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDhikrSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        children: controller.commonDhikrs.map((dhikr) => Padding(
          padding: EdgeInsets.only(right: 12.w),
          child: Obx(() {
            final isSelected = controller.selectedDhikr.value == dhikr;
            return GestureDetector(
              onTap: () => controller.selectDhikr(dhikr),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.darkCard,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(
                  dhikr,
                  style: AppTypography.caption.copyWith(
                    color: isSelected ? Colors.white : Colors.white38,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          }),
        )).toList(),
      ),
    );
  }
}

class ProgressPainter extends CustomPainter {
  final double progress;
  final Color color;

  ProgressPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, paint);

    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = 12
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
  bool shouldRepaint(covariant ProgressPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

