import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../routes/app_routes.dart';
import 'learning_controller.dart';

class LearningScreen extends GetView<LearningController> {
  const LearningScreen({super.key});

  static const List<String> _categories = ['All', 'Aqeedah', 'Fiqh', 'Seerah', 'Tafsir', 'Arabic'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text('Islamic Learning', style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != Routes.HOME,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            SizedBox(height: 24.h),
            _buildCategoryFilter(),
            SizedBox(height: 24.h),
            _buildContinueLearning(),
            SizedBox(height: 24.h),
            Obx(() => _buildCourseList()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Islamic Learning',
            style: AppTypography.h2.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8.h),
          Text(
            'Enhance your knowledge of Islam',
            style: AppTypography.body2.copyWith(color: Colors.white70),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              const Icon(Icons.school, color: Colors.white, size: 20),
              SizedBox(width: 8.w),
              Obx(() => Text(
                '${controller.courses.length} courses available',
                style: AppTypography.caption.copyWith(color: Colors.white70),
              )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 44.h,
      child: Obx(() => ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final cat = _categories[index];
          final isSelected = controller.selectedCategory.value == cat;
          return GestureDetector(
            onTap: () => controller.selectCategory(cat),
            child: Container(
              margin: EdgeInsets.only(right: 12.w),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.darkCard,
                borderRadius: BorderRadius.circular(AppRadius.full),
                border: Border.all(
                  color: isSelected ? AppColors.primary : Colors.white.withOpacity(0.1),
                ),
              ),
              child: Text(
                cat,
                style: AppTypography.caption.copyWith(
                  color: isSelected ? Colors.white : Colors.white54,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      )),
    );
  }

  Widget _buildContinueLearning() {
    return Obx(() {
      final inProgress = controller.courses.where((c) => c.progress > 0 && c.progress < 1.0).toList();
      if (inProgress.isEmpty) return const SizedBox.shrink();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Continue Learning', style: AppTypography.h3.copyWith(color: Colors.white)),
          SizedBox(height: 16.h),
          ...inProgress.map((course) => Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: _buildCourseCard(course),
          )),
          SizedBox(height: 24.h),
        ],
      );
    });
  }

  Widget _buildCourseList() {
    return Obx(() {
      if (controller.filteredCourses.isEmpty) {
        return Center(
          child: Text(
            'No courses found for this category.',
            style: AppTypography.body2.copyWith(color: Colors.white54),
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('All Courses', style: AppTypography.h3.copyWith(color: Colors.white)),
          SizedBox(height: 16.h),
          ...controller.filteredCourses.map((course) => Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: _buildCourseCard(course),
          )),
        ],
      );
    });
  }

  Widget _buildCourseCard(CourseModel course) {
    final gradientColors = _getCategoryGradient(course.category);

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradientColors, begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Center(
                  child: Icon(Icons.menu_book, color: Colors.white, size: 32.sp),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.title,
                      style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      course.instructor,
                      style: AppTypography.caption.copyWith(color: Colors.white54),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Icon(Icons.list_alt, color: Colors.white38, size: 14.sp),
                        SizedBox(width: 4.w),
                        Text(
                          '${course.lessonCount} lessons',
                          style: AppTypography.caption.copyWith(color: Colors.white38, fontSize: 10.sp),
                        ),
                        SizedBox(width: 16.w),
                        Icon(Icons.timer_outlined, color: Colors.white38, size: 14.sp),
                        SizedBox(width: 4.w),
                        Text(
                          '${course.durationHours}h',
                          style: AppTypography.caption.copyWith(color: Colors.white38, fontSize: 10.sp),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (course.progress > 0) ...[
            SizedBox(height: 16.h),
            LinearPercentIndicator(
              lineHeight: 6.h,
              percent: course.progress.clamp(0.0, 1.0),
              backgroundColor: Colors.white10,
              progressColor: AppColors.primary,
              barRadius: const Radius.circular(3),
              padding: EdgeInsets.zero,
            ),
            SizedBox(height: 4.h),
            Text(
              '${(course.progress * 100).toInt()}% complete',
              style: AppTypography.caption.copyWith(color: Colors.white38, fontSize: 10.sp),
            ),
          ],
        ],
      ),
    );
  }

  List<Color> _getCategoryGradient(String category) {
    switch (category) {
      case 'Aqeedah':
        return [const Color(0xFF6366F1), const Color(0xFF4338CA)];
      case 'Fiqh':
        return [const Color(0xFF0E9F6E), const Color(0xFF047857)];
      case 'Seerah':
        return [const Color(0xFFF59E0B), const Color(0xFFB45309)];
      case 'Tafsir':
        return [const Color(0xFFEC4899), const Color(0xFFBE185D)];
      case 'Arabic':
        return [const Color(0xFF8B5CF6), const Color(0xFF6D28D9)];
      default:
        return [AppColors.primary, AppColors.primaryDark];
    }
  }
}
