import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/premium_button.dart';
import '../controllers/auth_controller.dart';
import '../../../routes/app_routes.dart';

class RegisterScreen extends GetView<AuthController> {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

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
                "Create Account",
                style: AppTypography.h2.copyWith(color: Colors.white),
              ),
              SizedBox(height: 8.h),
              Text(
                "Join the Deen Daily community",
                style: AppTypography.body1.copyWith(color: Colors.white70),
              ),
              SizedBox(height: 40.h),
              
              _buildTextField(
                controller: nameController,
                hintText: "Full Name",
                icon: Icons.person_outline,
              ),
              SizedBox(height: 16.h),
              
              _buildTextField(
                controller: emailController,
                hintText: "Email",
                icon: Icons.email_outlined,
              ),
              SizedBox(height: 16.h),
              
              Obx(() => _buildTextField(
                controller: passwordController,
                hintText: "Password",
                icon: Icons.lock_outline,
                isPassword: true,
                obscureText: !controller.isPasswordVisible.value,
                onSuffixIconPressed: controller.togglePasswordVisibility,
              )),
              SizedBox(height: 16.h),
              
              Obx(() => _buildTextField(
                controller: confirmPasswordController,
                hintText: "Confirm Password",
                icon: Icons.lock_reset_outlined,
                isPassword: true,
                obscureText: !controller.isPasswordVisible.value,
                onSuffixIconPressed: controller.togglePasswordVisibility,
              )),
              
              SizedBox(height: 40.h),
              
              Obx(() => PremiumButton(
                text: "Create Account",
                isLoading: controller.isLoading.value,
                onPressed: () {
                  if (passwordController.text != confirmPasswordController.text) {
                    Get.snackbar("Error", "Passwords do not match");
                    return;
                  }
                  controller.register(
                    emailController.text.trim(),
                    passwordController.text.trim(),
                    nameController.text.trim(),
                  );
                },
              )),
              
              SizedBox(height: 32.h),
              Center(
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: RichText(
                    text: TextSpan(
                      text: "Already have an account? ",
                      style: AppTypography.body2.copyWith(color: Colors.white70),
                      children: [
                        TextSpan(
                          text: "Sign In →",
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
