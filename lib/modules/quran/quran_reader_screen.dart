import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/arabic_text.dart';
import '../../../widgets/common/shimmer_loader.dart';
import 'quran_controller.dart';

class QuranReaderScreen extends GetView<QuranController> {
  const QuranReaderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Obx(() => Column(
          children: [
            Text(
              controller.selectedSurah.value?.englishName ?? "Loading...",
              style: AppTypography.h3.copyWith(color: Colors.white, fontSize: 16.sp),
            ),
            Text(
              controller.selectedSurah.value?.name ?? "",
              style: AppTypography.arabicSmall.copyWith(color: AppColors.gold, fontSize: 14.sp),
            ),
          ],
        )),
        centerTitle: true,
        backgroundColor: AppColors.darkCard,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isReaderLoading.value) {
          return _buildLoadingReader();
        }
        return ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          itemCount: controller.currentSurahAyahs.length,
          separatorBuilder: (context, index) => SizedBox(height: 24.h),
          itemBuilder: (context, index) {
            final ayah = controller.currentSurahAyahs[index];
            return _buildAyahCard(ayah);
          },
        );
      }),
    );
  }

  Widget _buildLoadingReader() {
    return ListView.builder(
      padding: EdgeInsets.all(24.w),
      itemCount: 5,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: 24.h),
        child: Column(
          children: [
            ShimmerLoader(width: double.infinity, height: 100.h),
            SizedBox(height: 12.h),
            ShimmerLoader(width: double.infinity, height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildAyahCard(ayah) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Ayah Header (Number + Actions)
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: AppColors.darkCard,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: AppColors.primary,
                child: Text(
                  ayah.numberInSurah.toString(),
                  style: AppTypography.caption.copyWith(color: Colors.white, fontSize: 10.sp),
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.share_outlined, color: Colors.white38, size: 20),
                  SizedBox(width: 16.w),
                  const Icon(Icons.play_arrow_outlined, color: Colors.white38, size: 24),
                  SizedBox(width: 16.w),
                  const Icon(Icons.bookmark_border, color: Colors.white38, size: 20),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        // Arabic Text
        ArabicText(
          ayah.text,
          style: AppTypography.arabicLarge.copyWith(color: Colors.white),
          useGoldenGlow: true,
        ),
        SizedBox(height: 16.h),
        // Translation
        Text(
          ayah.translation,
          style: AppTypography.body2.copyWith(color: Colors.white70, height: 1.5),
        ),
      ],
    );
  }
}
