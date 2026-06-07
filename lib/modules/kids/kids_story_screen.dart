import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import 'kids_controller.dart';

class KidsStoryScreen extends GetView<KidsController> {
  const KidsStoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Story Time', style: AppTypography.h3.copyWith(color: const Color(0xFF2D3436))),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF2D3436)),
      ),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            _buildStoryCard(),
            SizedBox(height: 24.h),
            _buildReadAloudButton(),
            SizedBox(height: 24.h),
            Obx(() => _buildPageIndicator()),
            SizedBox(height: 16.h),
            Obx(() => _buildNavigation()),
          ],
        ),
      ),
    );
  }

  Widget _buildStoryCard() {
    return Obx(() {
      final story = controller.stories[controller.currentStoryIndex.value];
      return Expanded(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F9FA),
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(color: const Color(0xFFFFE66D), width: 2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF6B6B).withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 120.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6B6B).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                ),
                child: Center(
                  child: Icon(Icons.auto_stories, color: const Color(0xFFFF6B6B), size: 64.sp),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                story.title,
                style: AppTypography.h3.copyWith(color: const Color(0xFF2D3436), fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    story.pages[controller.currentPageIndex.value],
                    style: AppTypography.body1.copyWith(
                      color: const Color(0xFF2D3436),
                      fontSize: 18.sp,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildReadAloudButton() {
    return GestureDetector(
      onTap: () {
        final story = controller.stories[controller.currentStoryIndex.value];
        controller.playNasheed(story.id);
      },
      child: Obx(() {
        final isPlaying = controller.isPlayingNasheed.value;
        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          decoration: BoxDecoration(
            color: isPlaying ? const Color(0xFFFF6B6B) : const Color(0xFF4ECDC4),
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(isPlaying ? Icons.stop : Icons.play_arrow, color: Colors.white, size: 28.sp),
              SizedBox(width: 8.w),
              Text(
                isPlaying ? 'Stop Reading' : 'Read Aloud',
                style: AppTypography.button.copyWith(color: Colors.white),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildPageIndicator() {
    final totalPages = controller.stories[controller.currentStoryIndex.value].pages.length;
    final currentPage = controller.currentPageIndex.value + 1;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '$currentPage / $totalPages',
          style: AppTypography.body1.copyWith(
            color: const Color(0xFF2D3436),
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(width: 12.w),
        ...List.generate(totalPages, (index) {
          return Container(
            width: 8.w,
            height: 8.w,
            margin: EdgeInsets.symmetric(horizontal: 2.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: index == controller.currentPageIndex.value
                  ? const Color(0xFFFF6B6B)
                  : const Color(0xFFFFE66D).withOpacity(0.5),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildNavigation() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: controller.previousPage,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(AppRadius.full),
              border: Border.all(color: const Color(0xFFFFE66D)),
            ),
            child: Row(
              children: [
                const Icon(Icons.arrow_back_ios, color: Color(0xFF2D3436), size: 16),
                SizedBox(width: 4.w),
                Text('Previous', style: AppTypography.body1.copyWith(color: const Color(0xFF2D3436))),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: controller.nextPage,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: const Color(0xFFFF6B6B),
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: Row(
              children: [
                Text('Next', style: AppTypography.body1.copyWith(color: Colors.white)),
                SizedBox(width: 4.w),
                const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
