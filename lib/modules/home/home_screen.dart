import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../services/prayer_time_service.dart';
import '../../../routes/app_routes.dart';
import 'home_controller.dart';
import '../quran/quran_screen.dart';
import '../prayer/prayer_center_screen.dart';
import '../ai_assistant/ai_assistant_screen.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Obx(() => _buildBody()),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBody() {
    switch (controller.currentTabIndex.value) {
      case 0:
        return const HomeDashboard();
      case 1:
        return const QuranScreen();
      case 2:
        return const PrayerCenterScreen();
      case 3:
        return const AIAssistantScreen();
      case 4:
        return const ToolsExploreTab();
      default:
        return const HomeDashboard();
    }
  }

  Widget _buildBottomNav() {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: AppColors.darkCard.withOpacity(0.8),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, "Home", Icons.home_filled),
          _buildNavItem(1, "Quran", Icons.menu_book),
          _buildNavItem(2, "Prayer", Icons.access_time_filled),
          _buildNavItem(3, "Ustadh AI", Icons.auto_awesome),
          _buildNavItem(4, "Explore", Icons.grid_view_rounded),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, String label, IconData icon) {
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: Obx(() {
        final isSelected = controller.currentTabIndex.value == index;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : Colors.white38,
              size: 24,
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: AppTypography.caption.copyWith(
                color: isSelected ? AppColors.primary : Colors.white38,
                fontSize: 10.sp,
              ),
            ),
          ],
        );
      }),
    );
  }
}

class ToolsExploreTab extends StatelessWidget {
  const ToolsExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text("Explore", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Worship", style: AppTypography.caption.copyWith(color: Colors.white54, letterSpacing: 1.5)),
            SizedBox(height: 12.h),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16.w,
              crossAxisSpacing: 16.w,
              childAspectRatio: 1.1,
              children: [
                _buildToolCard("Qibla", Icons.explore_outlined, AppColors.fajrColor, () => Get.toNamed(Routes.QIBLA)),
                _buildToolCard("Tasbeeh", Icons.fingerprint_outlined, AppColors.ishaColor, () => Get.toNamed(Routes.TASBEEH)),
                _buildToolCard("Duas", Icons.favorite_border_rounded, AppColors.maghribColor, () => Get.toNamed(Routes.DUAS)),
                _buildToolCard("Hadith", Icons.menu_book_outlined, AppColors.fajrColor, () => Get.toNamed(Routes.HADITH)),
              ],
            ),
            SizedBox(height: 24.h),
            Text("Learning", style: AppTypography.caption.copyWith(color: Colors.white54, letterSpacing: 1.5)),
            SizedBox(height: 12.h),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16.w,
              crossAxisSpacing: 16.w,
              childAspectRatio: 1.1,
              children: [
                _buildToolCard("Quran", Icons.menu_book, AppColors.primary, () => Get.toNamed(Routes.QURAN)),
                _buildToolCard("Learn", Icons.school_outlined, AppColors.gold, () => Get.toNamed(Routes.LEARNING)),
                _buildToolCard("Kids", Icons.child_care_outlined, AppColors.info, () => Get.toNamed(Routes.KIDS)),
                _buildToolCard("Hifz", Icons.auto_stories_outlined, AppColors.success, () => Get.toNamed(Routes.HIFZ)),
              ],
            ),
            SizedBox(height: 24.h),
            Text("Tools", style: AppTypography.caption.copyWith(color: Colors.white54, letterSpacing: 1.5)),
            SizedBox(height: 12.h),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16.w,
              crossAxisSpacing: 16.w,
              childAspectRatio: 1.1,
              children: [
                _buildToolCard("Zakat", Icons.calculate_outlined, AppColors.gold, () => Get.toNamed(Routes.ZAKAT)),
                _buildToolCard("Mosque Finder", Icons.mosque_outlined, AppColors.primary, () => Get.toNamed(Routes.MOSQUE_FINDER)),
                _buildToolCard("Ramadan", Icons.nights_stay_outlined, AppColors.warning, () => Get.toNamed(Routes.RAMADAN)),
                _buildToolCard("Hajj", Icons.flight_outlined, AppColors.ishaColor, () => Get.toNamed(Routes.HAJJ)),
                _buildToolCard("Calendar", Icons.calendar_month_outlined, AppColors.info, () => Get.toNamed(Routes.CALENDAR)),
                _buildToolCard("Community", Icons.forum_outlined, AppColors.success, () => Get.toNamed(Routes.COMMUNITY)),
                _buildToolCard("Family", Icons.family_restroom_outlined, AppColors.maghribColor, () => Get.toNamed(Routes.FAMILY)),
                _buildToolCard("Goals", Icons.emoji_events_outlined, AppColors.gold, () => Get.toNamed(Routes.GOALS)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolCard(String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            SizedBox(height: 12.h),
            Text(
              title,
              style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 60.h),
                _buildHeader(),
                SizedBox(height: 24.h),
                _buildHijriBanner(),
                SizedBox(height: 24.h),
                _buildPrayerCountdown(),
                SizedBox(height: 24.h),
                _buildDailyAyah(),
                SizedBox(height: 100.h), // Bottom padding for nav
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => Get.toNamed(Routes.PROFILE),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.primary,
                child: const Icon(Icons.person, color: Colors.white),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Assalamu Alaikum,",
                    style: AppTypography.caption.copyWith(color: Colors.white70),
                  ),
                  Text(
                    "Brother",
                    style: AppTypography.h3.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.emoji_events_outlined, color: AppColors.gold),
              onPressed: () => Get.toNamed(Routes.GOALS),
            ),
            IconButton(
              icon: const Icon(Icons.settings_outlined, color: Colors.white),
              onPressed: () => Get.toNamed(Routes.PROFILE),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHijriBanner() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "15 Ramadan, 1445",
                style: AppTypography.h3.copyWith(color: Colors.white, fontSize: 18.sp),
              ),
              Text(
                "Saturday, 25 March",
                style: AppTypography.caption.copyWith(color: Colors.white70),
              ),
            ],
          ),
          const Icon(Icons.calendar_today_outlined, color: Colors.white, size: 32),
        ],
      ),
    );
  }

  Widget _buildPrayerCountdown() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        gradient: AppColors.fajrGradient,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: [
          BoxShadow(
            color: AppColors.fajrColor.withOpacity(0.3),
            blurRadius: 40,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            "Next Prayer",
            style: AppTypography.caption.copyWith(color: Colors.white70),
          ),
          SizedBox(height: 8.h),
          Text(
            "FAJR",
            style: AppTypography.h1.copyWith(color: Colors.white, letterSpacing: 2),
          ),
          Text(
            "الفجر",
            style: AppTypography.arabicMedium.copyWith(color: AppColors.gold, fontSize: 20.sp),
          ),
          SizedBox(height: 16.h),
          Text(
            "04 : 45 : 12",
            style: AppTypography.h1.copyWith(color: Colors.white, fontSize: 32.sp),
          ),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildPrayerStatus("Fajr", "05:12", true),
              _buildPrayerStatus("Dhuhr", "12:30", false),
              _buildPrayerStatus("Asr", "15:45", false),
              _buildPrayerStatus("Maghrib", "18:20", false),
              _buildPrayerStatus("Isha", "19:45", false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerStatus(String name, String time, bool isNext) {
    return Column(
      children: [
        Text(
          name[0],
          style: AppTypography.caption.copyWith(
            color: isNext ? Colors.white : Colors.white38,
            fontWeight: isNext ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        SizedBox(height: 4.h),
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isNext ? AppColors.primary : Colors.white10,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          time,
          style: AppTypography.caption.copyWith(
            color: isNext ? Colors.white : Colors.white38,
            fontSize: 10.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildDailyAyah() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Ayah of the Day",
                style: AppTypography.caption.copyWith(color: Colors.white70),
              ),
              const Icon(Icons.bookmark_border, color: AppColors.primary, size: 20),
            ],
          ),
          SizedBox(height: 16.h),
          Center(
            child: Text(
              "إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ",
              textAlign: TextAlign.center,
              style: AppTypography.arabicLarge.copyWith(color: AppColors.gold, fontSize: 24.sp),
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            "You alone we worship and You alone we ask for help.",
            textAlign: TextAlign.center,
            style: AppTypography.body2.copyWith(color: Colors.white70, fontStyle: FontStyle.italic),
          ),
          SizedBox(height: 12.h),
          Center(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Al-Fatihah : 5",
                style: AppTypography.caption.copyWith(color: Colors.white38, fontSize: 10.sp),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
