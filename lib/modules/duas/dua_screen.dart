import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/arabic_text.dart';
import '../../../widgets/common/shimmer_loader.dart';
import '../../../routes/app_routes.dart';
import 'dua_controller.dart';

class DuaScreen extends GetView<DuaController> {
  const DuaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Hisnul Muslim", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != Routes.HOME,
      ),
      body: Column(
        children: [
          _buildCategoryList(),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return _buildLoading();
              }
              if (controller.categoryDuas.isEmpty) {
                return const Center(child: Text("No Duas found for this category.", style: TextStyle(color: Colors.white70)));
              }
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                itemCount: controller.categoryDuas.length,
                itemBuilder: (context, index) {
                  return _buildDuaCard(controller.categoryDuas[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 50.h,
      child: Obx(() => ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        itemCount: controller.categories.length,
        itemBuilder: (context, index) {
          final category = controller.categories[index];
          final isSelected = controller.selectedCategory.value == category;
          return GestureDetector(
            onTap: () => controller.selectCategory(category),
            child: Container(
              margin: EdgeInsets.only(right: 12.w),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.darkCard,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Center(
                child: Text(
                  category,
                  style: AppTypography.caption.copyWith(
                    color: isSelected ? Colors.white : Colors.white38,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        },
      )),
    );
  }

  Widget _buildLoading() {
    return ListView.builder(
      padding: EdgeInsets.all(24.w),
      itemCount: 3,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: 16.h),
        child: ShimmerLoader(width: double.infinity, height: 200.h),
      ),
    );
  }

  Widget _buildDuaCard(dua) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  dua.title,
                  style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.share_outlined, color: Colors.white38, size: 20),
                  SizedBox(width: 12.w),
                  const Icon(Icons.play_arrow_outlined, color: Colors.white38, size: 24),
                ],
              ),
            ],
          ),
          SizedBox(height: 16.h),
          ArabicText(
            dua.arabic,
            style: AppTypography.arabicMedium.copyWith(color: Colors.white),
            useGoldenGlow: true,
          ),
          SizedBox(height: 16.h),
          Text(
            dua.transliteration,
            style: AppTypography.body2.copyWith(color: AppColors.primary, fontStyle: FontStyle.italic),
          ),
          SizedBox(height: 8.h),
          Text(
            dua.translation,
            style: AppTypography.body2.copyWith(color: Colors.white70),
          ),
          SizedBox(height: 12.h),
          Text(
            dua.source,
            style: AppTypography.caption.copyWith(color: AppColors.gold, fontSize: 10.sp),
          ),
        ],
      ),
    );
  }
}
