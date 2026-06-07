import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/premium_button.dart';
import '../controllers/auth_controller.dart';

class ForgotPasswordScreen extends GetView<AuthController> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: AppColors.darkBg,
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 80.h),
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
              ),
              SizedBox(height: 20.h),
              Text(
                "Reset Password",
                style: AppTypography.h2.copyWith(color: Colors.white),
              ),
              SizedBox(height: 8.h),
              Text(
                "Enter your email to receive a reset link",
                style: AppTypography.body1.copyWith(color: Colors.white70),
              ),
              SizedBox(height: 40.h),
              
              _buildTextField(
                controller: emailController,
                hintText: "Email",
                icon: Icons.email_outlined,
              ),
              
              SizedBox(height: 40.h),
              
              Obx(() => PremiumButton(
                text: "Send Reset Link",
                isLoading: controller.isLoading.value,
                onPressed: () {
                  if (emailController.text.trim().isNotEmpty) {
                    controller.sendPasswordResetEmail(emailController.text.trim());
                  } else {
                    Get.snackbar("Error", "Please enter your email");
                  }
                },
              )),
              
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: Colors.white10),
      ),
      child: TextField(
        controller: controller,
        style: AppTypography.body1.copyWith(color: Colors.white),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTypography.body1.copyWith(color: Colors.white38),
          prefixIcon: Icon(icon, color: Colors.white38, size: 20),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        ),
      ),
    );
  }
}
