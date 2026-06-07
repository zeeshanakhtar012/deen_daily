import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import 'qibla_controller.dart';

class QiblaScreen extends GetView<QiblaController> {
  const QiblaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060D1A),
      body: SafeArea(
        child: Stack(
          children: [
            _buildCompass(),
            _buildTopBar(),
            _buildBottomSheet(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
            ),
            const Spacer(),
            Text('Qibla Compass', style: AppTypography.h3.copyWith(color: Colors.white)),
            const Spacer(),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCompass() {
    return Center(
      child: Obx(() {
        final angle = controller.relativeQiblaAngle;
        return SizedBox(
          width: 320.w,
          height: 320.w,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(320.w, 320.w),
                painter: CompassPainter(
                  qiblaAngle: angle,
                  headingAngle: controller.compassHeading.value,
                ),
              ),
              // Kaaba icon at qibla direction
              Transform.rotate(
                angle: angle * math.pi / 180,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 32.w,
                      height: 32.w,
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.gold.withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Icon(Icons.diamond, color: Colors.white, size: 16.sp),
                      ),
                    ),
                    SizedBox(height: 48.h),
                  ],
                ),
              ),
              // Center text
              Obx(() => Text(
                '${controller.compassHeading.value.toStringAsFixed(0)}°',
                style: AppTypography.h2.copyWith(color: Colors.white70, fontSize: 16.sp),
              )),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildBottomSheet() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: const BoxDecoration(
          color: Color(0xFF0B1628),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() => Text(
              controller.cityName.value,
              style: AppTypography.h3.copyWith(color: Colors.white),
            )),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.near_me, color: AppColors.primary, size: 16.sp),
                SizedBox(width: 8.w),
                Obx(() => Text(
                  'Qibla: ${controller.qiblaDirection.value.toStringAsFixed(1)}°',
                  style: AppTypography.body2.copyWith(color: AppColors.primary),
                )),
                SizedBox(width: 24.w),
                Icon(Icons.location_on, color: AppColors.gold, size: 16.sp),
                SizedBox(width: 8.w),
                Obx(() => Text(
                  '${controller.distanceToMakkah.value.toStringAsFixed(0)} km',
                  style: AppTypography.body2.copyWith(color: AppColors.gold),
                )),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 12.w,
                  height: 12.w,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEF4444),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 8.w),
                Text('North', style: AppTypography.caption.copyWith(color: Colors.white54)),
                SizedBox(width: 24.w),
                Container(
                  width: 12.w,
                  height: 12.w,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 8.w),
                Text('Qibla', style: AppTypography.caption.copyWith(color: Colors.white54)),
              ],
            ),
            SizedBox(height: 16.h),
            Obx(() {
              final isCalibrated = controller.isCalibrated.value;
              return GestureDetector(
                onTap: controller.calibrateCompass,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  decoration: BoxDecoration(
                    gradient: isCalibrated ? AppColors.primaryGradient : AppColors.goldGradient,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isCalibrated ? Icons.check_circle : Icons.gps_fixed,
                        color: Colors.white,
                        size: 20.sp,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        isCalibrated ? 'Calibrated' : 'Calibrate Compass',
                        style: AppTypography.button.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class CompassPainter extends CustomPainter {
  final double qiblaAngle;
  final double headingAngle;

  CompassPainter({required this.qiblaAngle, required this.headingAngle});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = math.min(size.width, size.height) / 2;
    final innerRadius = outerRadius - 20;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-headingAngle * math.pi / 180);

    // Draw outer ring
    final outerPaint = Paint()
      ..color = const Color(0xFF1A2740)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(Offset.zero, outerRadius, outerPaint);

    // Draw Islamic geometric pattern (simplified)
    final patternPaint = Paint()
      ..color = const Color(0xFF2A3A5C)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = 0; i < 24; i++) {
      final angle = (i * 15) * math.pi / 180;
      canvas.drawLine(
        Offset(innerRadius * math.cos(angle), innerRadius * math.sin(angle)),
        Offset(outerRadius * math.cos(angle), outerRadius * math.sin(angle)),
        patternPaint,
      );
    }

    // Draw degree markings
    for (int i = 0; i < 72; i++) {
      final angle = (i * 5) * math.pi / 180;
      final isMain = i % 18 == 0;
      final inner = isMain ? outerRadius - 20 : outerRadius - 12;
      canvas.drawLine(
        Offset(inner * math.cos(angle), inner * math.sin(angle)),
        Offset(outerRadius * math.cos(angle), outerRadius * math.sin(angle)),
        Paint()
          ..color = isMain ? Colors.white70 : Colors.white24
          ..strokeWidth = isMain ? 2 : 1,
      );
    }

    // Draw cardinal directions
    final dirPaint = Paint()..color = Colors.white;
    final dirStyle = AppTypography.caption.copyWith(color: Colors.white, fontSize: 10.sp);

    // N - Red
    final nPaint = Paint()..color = const Color(0xFFEF4444);
    canvas.drawLine(
      Offset(0, -outerRadius + 5),
      Offset(0, -outerRadius + 25),
      nPaint..strokeWidth = 3,
    );

    // Qibla direction indicator
    final qiblaPaint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    canvas.rotate(qiblaAngle * math.pi / 180);
    canvas.drawLine(
      Offset(0, -innerRadius + 10),
      Offset(0, -outerRadius + 5),
      qiblaPaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CompassPainter oldDelegate) {
    return oldDelegate.qiblaAngle != qiblaAngle || oldDelegate.headingAngle != headingAngle;
  }
}
