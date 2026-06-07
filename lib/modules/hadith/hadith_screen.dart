import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/arabic_text.dart';
import '../../../widgets/common/shimmer_loader.dart';
import 'hadith_controller.dart';

class HadithScreen extends GetView<HadithController> {
  const HadithScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Hadith Collections", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return _buildLoading();
        }
        return ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          itemCount: controller.dailyHadiths.length,
          itemBuilder: (context, index) {
            final hadith = controller.dailyHadiths[index];
            return _buildHadithCard(hadith);
          },
        );
      }),
    );
  }

  Widget _buildLoading() {
    return ListView.builder(
      padding: EdgeInsets.all(24.w),
      itemCount: 3,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: 16.h),
        child: ShimmerLoader(width: double.infinity, height: 180.h),
      ),
    );
  }

  Widget _buildHadithCard(hadith) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.menu_book, color: AppColors.primary, size: 20),
              SizedBox(width: 12.w),
              Text(
                hadith.book,
                style: AppTypography.caption.copyWith(color: Colors.white70, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              const Icon(Icons.share_outlined, color: Colors.white38, size: 20),
            ],
          ),
          SizedBox(height: 16.h),
          ArabicText(
            hadith.text,
            style: AppTypography.arabicMedium.copyWith(color: Colors.white),
            useGoldenGlow: true,
          ),
          SizedBox(height: 16.h),
          Text(
            hadith.translation,
            style: AppTypography.body2.copyWith(color: Colors.white70, fontStyle: FontStyle.italic),
          ),
          SizedBox(height: 12.h),
          Text(
            hadith.source,
            style: AppTypography.caption.copyWith(color: AppColors.gold, fontSize: 10.sp),
          ),
        ],
      ),
    );
  }
}
