import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/color_constants.dart';
import '../../themes/app_typography.dart';
import '../../routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));
    Get.offNamed(Routes.ONBOARDING);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.darkGradient,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo Placeholder (Replace with SVG when available)
                const Icon(
                  Icons.auto_awesome, // Using a generic icon for now
                  color: AppColors.primary,
                  size: 80,
                )
                    .animate()
                    .fadeIn(duration: 800.ms)
                    .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.0, 1.0)),
                
                const SizedBox(height: 24),
                
                Text(
                  "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ",
                  style: AppTypography.arabicMedium.copyWith(
                    color: AppColors.gold,
                    fontSize: 24.sp,
                  ),
                )
                    .animate(delay: 600.ms)
                    .slideY(begin: 0.5, end: 0, duration: 600.ms)
                    .fadeIn(),
                
                const SizedBox(height: 8),
                
                Text(
                  "DEEN DAILY",
                  style: AppTypography.h2.copyWith(
                    color: Colors.white,
                    letterSpacing: 4,
                  ),
                ).animate(delay: 800.ms).fadeIn(),
              ],
            ),
            Positioned(
              bottom: 40.h,
              child: Text(
                "by SoftMat",
                style: AppTypography.caption.copyWith(
                  color: Colors.grey,
                ),
              ).animate(delay: 1200.ms).fadeIn(),
            ),
          ],
        ),
      ),
    );
  }
}
