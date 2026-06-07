import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/premium_button.dart';
import '../../../widgets/common/glass_card.dart';
import '../controllers/auth_controller.dart';
import '../../../routes/app_routes.dart';

class LoginScreen extends GetView<AuthController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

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
              SizedBox(height: 100.h),
              // Logo placeholder
              Center(
                child: Column(
                  children: [
                    const Icon(Icons.auto_awesome, color: AppColors.primary, size: 48),
                    SizedBox(height: 16.h),
                    Text(
                      "Welcome Back",
                      style: AppTypography.h2.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 48.h),
              
              // Social Login Buttons
              PremiumButton(
                text: "Continue with Google",
                icon: const Icon(Icons.g_mobiledata, color: AppColors.secondary, size: 28),
                gradient: const LinearGradient(colors: [Colors.white, Colors.white]),
                onPressed: controller.signInWithGoogle,
              ),
              
              SizedBox(height: 24.h),
              Center(
                child: Text(
                  "— or continue with email —",
                  style: AppTypography.body2.copyWith(color: Colors.white70),
                ),
              ),
              SizedBox(height: 24.h),
              
              // Email Field
              _buildTextField(
                controller: emailController,
                hintText: "Email",
                icon: Icons.email_outlined,
              ),
              SizedBox(height: 16.h),
              
              // Password Field
              Obx(() => _buildTextField(
                controller: passwordController,
                hintText: "Password",
                icon: Icons.lock_outline,
                isPassword: true,
                obscureText: !controller.isPasswordVisible.value,
                onSuffixIconPressed: controller.togglePasswordVisibility,
              )),
              
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Get.toNamed(Routes.FORGOT_PASSWORD),
                  child: Text(
                    "Forgot Password?",
                    style: AppTypography.caption.copyWith(color: AppColors.primary),
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              
              Obx(() => PremiumButton(
                text: "Sign In",
                isLoading: controller.isLoading.value,
                onPressed: () => controller.login(
                  emailController.text.trim(),
                  passwordController.text.trim(),
                ),
              )),
              
              SizedBox(height: 32.h),
              Center(
                child: GestureDetector(
                  onTap: () => Get.toNamed(Routes.REGISTER),
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: AppTypography.body2.copyWith(color: Colors.white70),
                      children: [
                        TextSpan(
                          text: "Create one →",
                          style: AppTypography.body2.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              Center(
                child: TextButton(
                  onPressed: () => Get.offNamed(Routes.HOME),
                  child: Text(
                    "Continue as Guest",
                    style: AppTypography.body2.copyWith(color: Colors.white38),
                  ),
                ),
              ),
              SizedBox(height: 40.h),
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
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onSuffixIconPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: Colors.white10),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: AppTypography.body1.copyWith(color: Colors.white),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTypography.body1.copyWith(color: Colors.white38),
          prefixIcon: Icon(icon, color: Colors.white38, size: 20),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: Colors.white38,
                    size: 20,
                  ),
                  onPressed: onSuffixIconPressed,
                )
              : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        ),
      ),
    );
  }
}
