import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../core/constants/color_constants.dart';
import '../../core/constants/app_constants.dart';
import '../../themes/app_typography.dart';
import '../../widgets/common/premium_button.dart';
import '../../routes/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  bool _isLastPage = false;

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: "Your Complete Islamic Companion",
      subtitle: "Prayer, Quran, Dhikr, and more — all in one place",
      gradient: AppColors.darkGradient,
      icon: Icons.mosque_outlined,
      buttonText: "Begin Your Journey →",
    ),
    OnboardingData(
      title: "Never Miss a Prayer",
      subtitle: "Automatic times, Adhan alerts, Qibla direction",
      gradient: AppColors.fajrGradient,
      icon: Icons.access_time_outlined,
    ),
    OnboardingData(
      title: "Complete Quran Experience",
      subtitle: "Read, listen, memorize with Hifz tracker",
      gradient: AppColors.dhuhrGradient,
      icon: Icons.menu_book_outlined,
    ),
    OnboardingData(
      title: "Grow in Knowledge",
      subtitle: "Hadith, Duas, Islamic AI assistant",
      gradient: AppColors.asrGradient,
      icon: Icons.lightbulb_outline,
    ),
    OnboardingData(
      title: "Personalize Your Experience",
      subtitle: "Select your madhab and calculation method to get started",
      gradient: AppColors.primaryGradient,
      icon: Icons.settings_suggest_outlined,
      isLast: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (index) {
              setState(() {
                _isLastPage = index == _pages.length - 1;
              });
            },
            itemBuilder: (context, index) {
              return OnboardingPage(data: _pages[index]);
            },
          ),
          Positioned(
            bottom: 120.h,
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: _pageController,
                count: _pages.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: AppColors.primary,
                  dotColor: Colors.white.withOpacity(0.3),
                  dotHeight: 8.h,
                  dotWidth: 8.w,
                  expansionFactor: 4,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 40.h,
            left: 24.w,
            right: 24.w,
            child: _isLastPage
                ? PremiumButton(
                    text: "Get Started",
                    onPressed: () => Get.offNamed(Routes.LOGIN),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () => _pageController.jumpToPage(_pages.length - 1),
                        child: Text(
                          "Skip",
                          style: AppTypography.body2.copyWith(color: Colors.white70),
                        ),
                      ),
                      PremiumButton(
                        text: "Next",
                        width: 140.w,
                        onPressed: () {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String subtitle;
  final LinearGradient gradient;
  final IconData icon;
  final String? buttonText;
  final bool isLast;

  OnboardingData({
    required this.title,
    required this.subtitle,
    required this.gradient,
    required this.icon,
    this.buttonText,
    this.isLast = false,
  });
}

class OnboardingPage extends StatelessWidget {
  final OnboardingData data;

  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 40.w),
      decoration: BoxDecoration(gradient: data.gradient),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            data.icon,
            size: 120.sp,
            color: Colors.white,
          ),
          SizedBox(height: 60.h),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: AppTypography.h2.copyWith(color: Colors.white),
          ),
          SizedBox(height: 20.h),
          Text(
            data.subtitle,
            textAlign: TextAlign.center,
            style: AppTypography.body1.copyWith(color: Colors.white.withOpacity(0.8)),
          ),
        ],
      ),
    );
  }
}
