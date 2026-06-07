import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:math' as math;
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../routes/app_routes.dart';
import 'hajj_controller.dart';

class HajjScreen extends GetView<HajjController> {
  const HajjScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Obx(() => Text(
          "${controller.selectedMode.value == 'hajj' ? 'Hajj' : 'Umrah'} Guide",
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
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            _buildModeToggle(),
            SizedBox(height: 20.h),
            _buildProgressIndicator(),
            SizedBox(height: 24.h),
            Obx(() {
              if (controller.steps.isEmpty) {
                return Center(
                  child: Text(
                    "Loading steps...",
                    style: AppTypography.body1.copyWith(color: Colors.white54),
                  ),
                );
              }
              return _buildStepCard(controller.steps[controller.currentStep.value]);
            }),
            SizedBox(height: 16.h),
            _buildNavigationButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildModeToggle() {
    return Obx(() => Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => controller.selectMode('hajj'),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: BoxDecoration(
                  color: controller.selectedMode.value == 'hajj' ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Center(
                  child: Text(
                    "Hajj",
                    style: AppTypography.button.copyWith(
                      color: controller.selectedMode.value == 'hajj' ? Colors.white : Colors.white38,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => controller.selectMode('umrah'),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: BoxDecoration(
                  color: controller.selectedMode.value == 'umrah' ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Center(
                  child: Text(
                    "Umrah",
                    style: AppTypography.button.copyWith(
                      color: controller.selectedMode.value == 'umrah' ? Colors.white : Colors.white38,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ));
  }

  Widget _buildProgressIndicator() {
    return Obx(() {
      final total = controller.steps.length;
      final completed = controller.steps.where((s) => s.isCompleted).length;
      final progress = total > 0 ? completed / total : 0.0;

      return Column(
        children: [
          SizedBox(
            width: 120.w,
            height: 120.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: Size(120.w, 120.w),
                  painter: _ProgressPainter(
                    progress: progress,
                    color: AppColors.primary,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${(progress * 100).toInt()}%",
                      style: AppTypography.h2.copyWith(color: Colors.white),
                    ),
                    Text(
                      "Complete",
                      style: AppTypography.caption.copyWith(color: Colors.white38),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Obx(() => Text(
            "Step ${controller.currentStep.value + 1} of ${controller.steps.length}",
            style: AppTypography.body2.copyWith(color: Colors.white54),
          )),
        ],
      );
    });
  }

  Widget _buildStepCard(RitualStep step) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  color: step.isCompleted ? AppColors.success : AppColors.primary.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: step.isCompleted
                      ? const Icon(Icons.check, color: Colors.white, size: 18)
                      : Text(
                          '${step.stepNumber}',
                          style: AppTypography.body1.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                        ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  step.title,
                  style: AppTypography.h3.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Container(
            height: 140.h,
            decoration: BoxDecoration(
              color: AppColors.darkSurface,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Center(
              child: Icon(Icons.image_outlined, color: Colors.white24, size: 48.sp),
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            step.description,
            style: AppTypography.body2.copyWith(color: Colors.white70),
          ),
          if (step.arabicDua != null) ...[
            SizedBox(height: 16.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.darkSurface,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Column(
                children: [
                  Text(
                    step.arabicDua!,
                    textAlign: TextAlign.center,
                    style: AppTypography.arabicMedium.copyWith(color: Colors.white),
                  ),
                  if (step.translation != null) ...[
                    SizedBox(height: 8.h),
                    Text(
                      step.translation!,
                      textAlign: TextAlign.center,
                      style: AppTypography.caption.copyWith(color: Colors.white54),
                    ),
                  ],
                ],
              ),
            ),
          ],
          SizedBox(height: 16.h),
          Center(
            child: GestureDetector(
              onTap: () => controller.markStepComplete(controller.currentStep.value),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: step.isCompleted ? Colors.transparent : AppColors.primary,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  border: step.isCompleted ? Border.all(color: AppColors.success) : null,
                ),
                child: Text(
                  step.isCompleted ? "Completed" : "Mark as Complete",
                  style: AppTypography.button.copyWith(
                    color: step.isCompleted ? AppColors.success : Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Obx(() => Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: controller.currentStep.value > 0 ? controller.prevStep : null,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                color: controller.currentStep.value > 0 ? AppColors.darkCard : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Center(
                child: Text(
                  "Previous",
                  style: AppTypography.button.copyWith(
                    color: controller.currentStep.value > 0 ? Colors.white : Colors.white24,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: GestureDetector(
            onTap: controller.currentStep.value < controller.steps.length - 1 ? controller.nextStep : null,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 14.h),
              decoration: BoxDecoration(
                gradient: controller.currentStep.value < controller.steps.length - 1
                    ? AppColors.primaryGradient
                    : null,
                color: controller.currentStep.value >= controller.steps.length - 1
                    ? AppColors.darkCard
                    : null,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Center(
                child: Text(
                  "Next",
                  style: AppTypography.button.copyWith(
                    color: controller.currentStep.value < controller.steps.length - 1
                        ? Colors.white
                        : Colors.white24,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    ));
  }
}

class _ProgressPainter extends CustomPainter {
  final double progress;
  final Color color;

  _ProgressPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, paint);

    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = 10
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
  bool shouldRepaint(covariant _ProgressPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}


