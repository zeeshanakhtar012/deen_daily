import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/shimmer_loader.dart';
import 'quran_controller.dart';
import '../../../routes/app_routes.dart';

class QuranScreen extends GetView<QuranController> {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Holy Quran", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != Routes.HOME,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return _buildLoadingList();
        }
        return ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          itemCount: controller.surahList.length,
          itemBuilder: (context, index) {
            final surah = controller.surahList[index];
            return _buildSurahCard(surah);
          },
        );
      }),
    );
  }

  Widget _buildLoadingList() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      itemCount: 10,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: 16.h),
        child: ShimmerLoader(width: double.infinity, height: 80.h),
      ),
    );
  }

  Widget _buildSurahCard(surah) {
    return GestureDetector(
      onTap: () {
        controller.loadSurah(surah.number);
        Get.toNamed(Routes.QURAN_READER);
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            // Surah Number with badge
            Stack(
              alignment: Alignment.center,
              children: [
                const Icon(Icons.hexagon_outlined, color: AppColors.gold, size: 40),
                Text(
                  surah.number.toString(),
                  style: AppTypography.caption.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(width: 16.w),
            // Surah Name EN
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    surah.englishName,
                    style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "${surah.revelationType} • ${surah.numberOfAyahs} Verses",
                    style: AppTypography.caption.copyWith(color: Colors.white38),
                  ),
                ],
              ),
            ),
            // Surah Name AR
            Text(
              surah.name,
              style: AppTypography.arabicMedium.copyWith(color: AppColors.gold, fontSize: 18.sp),
            ),
          ],
        ),
      ),
    );
  }
}
