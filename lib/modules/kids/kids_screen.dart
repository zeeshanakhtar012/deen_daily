import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../routes/app_routes.dart';
import 'kids_controller.dart';
import 'kids_story_screen.dart';

class KidsScreen extends GetView<KidsController> {
  const KidsScreen({super.key});

  static const List<Color> _sectionColors = [
    Color(0xFFFF6B6B),
    Color(0xFF4ECDC4),
    Color(0xFFFFE66D),
    Color(0xFFA8E6CF),
  ];

  static const List<IconData> _sectionIcons = [
    Icons.auto_stories,
    Icons.text_fields,
    Icons.quiz_outlined,
    Icons.music_note,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Kids Zone', style: AppTypography.h3.copyWith(color: const Color(0xFF2D3436))),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != Routes.HOME,
        iconTheme: const IconThemeData(color: Color(0xFF2D3436)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            SizedBox(height: 24.h),
            _buildAchievementStars(),
            SizedBox(height: 24.h),
            _buildSectionGrid(),
            SizedBox(height: 24.h),
            Obx(() {
              if (controller.selectedSection.value == 'stories' && controller.stories.isNotEmpty) {
                return _buildStoriesPreview();
              }
              return const SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFE66D), Color(0xFFFF6B6B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Assalamu Alaikum!',
                  style: AppTypography.h2.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Let\'s learn about Islam in a fun way!',
                  style: AppTypography.body1.copyWith(color: Colors.white.withOpacity(0.9)),
                ),
              ],
            ),
          ),
          Text('🌟🧕👳', style: TextStyle(fontSize: 48.sp)),
        ],
      ),
    );
  }

  Widget _buildAchievementStars() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Icon(
            index < 3 ? Icons.star : Icons.star_border,
            color: const Color(0xFFFFE66D),
            size: 36.sp,
          ),
        );
      }),
    );
  }

  Widget _buildSectionGrid() {
    final sections = ['Stories', 'Letters', 'Quizzes', 'Nasheeds'];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.1,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.w,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            controller.selectSection(sections[index].toLowerCase());
            if (sections[index] == 'Stories' && controller.stories.isNotEmpty) {
              Get.to(() => const KidsStoryScreen());
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: _sectionColors[index].withOpacity(0.15),
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(color: _sectionColors[index].withOpacity(0.4), width: 2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 64.w,
                  height: 64.w,
                  decoration: BoxDecoration(
                    color: _sectionColors[index].withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(_sectionIcons[index], color: _sectionColors[index], size: 32.sp),
                ),
                SizedBox(height: 12.h),
                Text(
                  sections[index],
                  style: AppTypography.body1.copyWith(
                    color: const Color(0xFF2D3436),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStoriesPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Popular Stories', style: AppTypography.h3.copyWith(color: const Color(0xFF2D3436))),
        SizedBox(height: 12.h),
        SizedBox(
          height: 200.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.stories.length,
            itemBuilder: (context, index) {
              final story = controller.stories[index];
              return GestureDetector(
                onTap: () {
                  controller.currentStoryIndex.value = index;
                  controller.currentPageIndex.value = 0;
                  Get.to(() => const KidsStoryScreen());
                },
                child: Container(
                  width: 240.w,
                  margin: EdgeInsets.only(right: 16.w),
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(color: const Color(0xFFFFE66D), width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 80.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF6B6B).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Center(
                          child: Icon(Icons.auto_stories, color: const Color(0xFFFF6B6B), size: 40.sp),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        story.title,
                        style: AppTypography.body1.copyWith(
                          color: const Color(0xFF2D3436),
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        '${story.pages.length} pages',
                        style: AppTypography.caption.copyWith(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
