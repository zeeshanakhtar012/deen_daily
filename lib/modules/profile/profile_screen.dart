import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/premium_button.dart';
import '../../../widgets/common/glass_card.dart';
import 'profile_controller.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Profile & Settings", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            _buildProfileHeader(),
            SizedBox(height: 32.h),
            _buildSettingsSection("Account", [
              _buildSettingTile("Edit Profile", Icons.person_outline, onTap: () {}),
              _buildSettingTile("Location Settings", Icons.location_on_outlined, subtitle: controller.locationName.value, onTap: () {}),
            ]),
            SizedBox(height: 24.h),
            _buildSettingsSection("Preferences", [
              _buildToggleTile("Push Notifications", Icons.notifications_active_outlined, controller.pushNotifications.value, controller.togglePushNotifications),
              _buildToggleTile("Daily Reminders", Icons.access_alarm, controller.dailyReminders.value, controller.toggleDailyReminders),
              _buildSettingTile("Language", Icons.language, subtitle: controller.selectedLanguage.value, onTap: () {}),
            ]),
            SizedBox(height: 24.h),
            _buildSettingsSection("Support", [
              _buildSettingTile("Help Center", Icons.help_outline, onTap: () {}),
              _buildSettingTile("Privacy Policy", Icons.privacy_tip_outlined, onTap: () {}),
            ]),
            SizedBox(height: 40.h),
            PremiumButton(
              text: "Log Out",
              icon: const Icon(Icons.logout, color: Colors.white),
              gradient: const LinearGradient(colors: [Colors.redAccent, Colors.red]),
              onPressed: controller.logout,
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return GlassCard(
      child: Row(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: AppColors.primary,
            child: Text(
              controller.user.value?.displayName?.substring(0, 1).toUpperCase() ?? "G",
              style: AppTypography.h1.copyWith(color: Colors.white),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.user.value?.displayName ?? "Guest User",
                  style: AppTypography.h3.copyWith(color: Colors.white),
                ),
                SizedBox(height: 4.h),
                Text(
                  controller.user.value?.email ?? "Sign in to sync data",
                  style: AppTypography.caption.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTypography.caption.copyWith(color: Colors.white38, fontWeight: FontWeight.bold)),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            color: AppColors.darkCard,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildSettingTile(String title, IconData icon, {String? subtitle, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(title, style: AppTypography.body1.copyWith(color: Colors.white)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (subtitle != null) Text(subtitle, style: AppTypography.caption.copyWith(color: AppColors.primary)),
          const Icon(Icons.chevron_right, color: Colors.white38),
        ],
      ),
      onTap: onTap,
    );
  }

  Widget _buildToggleTile(String title, IconData icon, bool value, Function(bool) onChanged) {
    return Obx(() => SwitchListTile(
      secondary: Icon(icon, color: Colors.white70),
      title: Text(title, style: AppTypography.body1.copyWith(color: Colors.white)),
      value: value,
      activeColor: AppColors.primary,
      onChanged: onChanged,
    ));
  }
}
