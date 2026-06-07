import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import 'settings_controller.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text('Settings', style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != '/home',
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('APPEARANCE'),
            SizedBox(height: 12.h),
            _buildDarkModeToggle(),
            _buildLanguageSelector(),
            SizedBox(height: 32.h),
            _buildSectionHeader('PRAYER SETTINGS'),
            SizedBox(height: 12.h),
            _buildCalculationMethod(),
            _buildMadhabSelector(),
            _buildHighLatMethod(),
            _buildAdhanSound(),
            _buildIqamaTimings(),
            SizedBox(height: 32.h),
            _buildSectionHeader('NOTIFICATIONS'),
            SizedBox(height: 12.h),
            _buildNotificationToggle('Prayer Notifications', controller.notificationsEnabled, controller.toggleNotifications, Icons.notifications_none),
            _buildNotificationToggle('Daily Ayah', controller.dailyAyahNotification, controller.toggleDailyAyah, Icons.menu_book),
            _buildNotificationToggle('Goal Reminders', controller.goalReminders, controller.toggleGoalReminders, Icons.emoji_events_outlined),
            SizedBox(height: 32.h),
            _buildSectionHeader('QURAN'),
            SizedBox(height: 12.h),
            _buildQuranFontSize(),
            _buildTranslationToggle(),
            SizedBox(height: 32.h),
            _buildSectionHeader('ACCOUNT'),
            SizedBox(height: 12.h),
            _buildActionTile('Clear Cache', Icons.cleaning_services_outlined, controller.clearCache, Colors.white70),
            _buildActionTile('Export Data', Icons.download_outlined, controller.exportData, Colors.white70),
            _buildActionTile('Delete Account', Icons.delete_forever_outlined, controller.deleteAccount, AppColors.error),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(left: 4.w),
      child: Text(
        title,
        style: AppTypography.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold, letterSpacing: 1.5),
      ),
    );
  }

  Widget _buildSettingsTile({
    required String title,
    required Widget trailing,
    required IconData leadingIcon,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(leadingIcon, color: Colors.white54, size: 22.sp),
        title: Text(title, style: AppTypography.body2.copyWith(color: Colors.white)),
        trailing: trailing,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      ),
    );
  }

  Widget _buildDarkModeToggle() {
    return _buildSettingsTile(
      title: 'Dark Mode',
      leadingIcon: controller.isDarkMode.value ? Icons.dark_mode : Icons.light_mode,
      trailing: Obx(() => Switch(
        value: controller.isDarkMode.value,
        onChanged: (_) => controller.toggleDarkMode(),
        activeColor: AppColors.primary,
      )),
    );
  }

  Widget _buildLanguageSelector() {
    return Obx(() => _buildSettingsTile(
      title: 'Language',
      leadingIcon: Icons.language,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            controller.language.value.toUpperCase(),
            style: AppTypography.caption.copyWith(color: Colors.white54),
          ),
          SizedBox(width: 8.w),
          const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 14),
        ],
      ),
      onTap: () => _showPicker(
        'Select Language',
        controller.availableLanguages,
        (selected) => controller.updateLanguage(selected),
      ),
    ));
  }

  Widget _buildCalculationMethod() {
    return Obx(() => _buildSettingsTile(
      title: 'Calculation Method',
      leadingIcon: Icons.calculate_outlined,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(controller.calculationMethod.value, style: AppTypography.caption.copyWith(color: Colors.white54)),
          SizedBox(width: 8.w),
          const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 14),
        ],
      ),
      onTap: () => _showPicker(
        'Calculation Method',
        controller.calculationMethods,
        (selected) => controller.updateCalculationMethod(selected),
      ),
    ));
  }

  Widget _buildMadhabSelector() {
    return Obx(() => _buildSettingsTile(
      title: 'Madhab',
      leadingIcon: Icons.account_balance_outlined,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(controller.madhab.value, style: AppTypography.caption.copyWith(color: Colors.white54)),
          SizedBox(width: 8.w),
          const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 14),
        ],
      ),
      onTap: () => _showPicker(
        'Select Madhab',
        controller.madhabs,
        (selected) => controller.updateMadhab(selected),
      ),
    ));
  }

  Widget _buildHighLatMethod() {
    return Obx(() => _buildSettingsTile(
      title: 'High Latitude Method',
      leadingIcon: Icons.explore_outlined,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(controller.highLatMethod.value, style: AppTypography.caption.copyWith(color: Colors.white54)),
          SizedBox(width: 8.w),
          const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 14),
        ],
      ),
      onTap: () => _showPicker(
        'High Latitude Method',
        controller.highLatMethods,
        (selected) => controller.updateHighLatMethod(selected),
      ),
    ));
  }

  Widget _buildAdhanSound() {
    return Obx(() => _buildSettingsTile(
      title: 'Adhan Sound',
      leadingIcon: Icons.volume_up_outlined,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(controller.adhanSound.value, style: AppTypography.caption.copyWith(color: Colors.white54)),
          SizedBox(width: 8.w),
          GestureDetector(
            onTap: controller.previewAdhan,
            child: Icon(Icons.play_circle_outline, color: AppColors.primary, size: 20.sp),
          ),
        ],
      ),
      onTap: () => _showPicker(
        'Adhan Sound',
        controller.adhanSounds,
        (selected) => controller.updateAdhanSound(selected),
      ),
    ));
  }

  Widget _buildIqamaTimings() {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              children: [
                Icon(Icons.timer_outlined, color: Colors.white54, size: 22.sp),
                SizedBox(width: 12.w),
                Text('Iqama Timings', style: AppTypography.body2.copyWith(color: Colors.white)),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Divider(color: Colors.white10, height: 1.h),
          ),
          ...controller.iqamaTimings.entries.map((entry) => _buildIqamaRow(entry.key, entry.value)),
        ],
      ),
    );
  }

  Widget _buildIqamaRow(String prayer, String timing) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Row(
        children: [
          SizedBox(width: 34.w),
          Expanded(
            child: Text(prayer, style: AppTypography.body2.copyWith(color: Colors.white70)),
          ),
          Text(timing, style: AppTypography.caption.copyWith(color: Colors.white54)),
          SizedBox(width: 8.w),
          const Icon(Icons.edit_outlined, color: Colors.white24, size: 16),
        ],
      ),
    );
  }

  Widget _buildNotificationToggle(String title, RxBool rxValue, VoidCallback onToggle, IconData icon) {
    return Obx(() => _buildSettingsTile(
      title: title,
      leadingIcon: icon,
      trailing: Switch(
        value: rxValue.value,
        onChanged: (_) => onToggle(),
        activeColor: AppColors.primary,
      ),
    ));
  }

  Widget _buildQuranFontSize() {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.text_fields, color: Colors.white54, size: 22.sp),
                SizedBox(width: 12.w),
                Text('Font Size', style: AppTypography.body2.copyWith(color: Colors.white)),
                const Spacer(),
                Text(
                  '${controller.quranFontSize.value.toInt()}',
                  style: AppTypography.caption.copyWith(color: Colors.white54),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            SliderTheme(
              data: SliderThemeData(
                trackHeight: 4.h,
                thumbShape: RoundSliderThumbShape(enabledThumbRadius: 10.sp),
                activeTrackColor: AppColors.primary,
                inactiveTrackColor: Colors.white10,
                thumbColor: AppColors.primary,
              ),
              child: Slider(
                value: controller.quranFontSize.value,
                min: 14.0,
                max: 36.0,
                divisions: 11,
                onChanged: controller.updateQuranFontSize,
              ),
            ),
          ],
        )),
      ),
    );
  }

  Widget _buildTranslationToggle() {
    return Obx(() => _buildSettingsTile(
      title: 'Translation',
      leadingIcon: Icons.translate,
      trailing: Switch(
        value: controller.translationEnabled.value,
        onChanged: (_) => controller.toggleTranslation(),
        activeColor: AppColors.primary,
      ),
    ));
  }

  Widget _buildActionTile(String title, IconData icon, VoidCallback onTap, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: color, size: 22.sp),
        title: Text(title, style: AppTypography.body2.copyWith(color: color)),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 14),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      ),
    );
  }

  void _showPicker(String title, List<String> items, void Function(String) onSelect) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(24.w),
        decoration: const BoxDecoration(
          color: AppColors.darkSurface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTypography.h3.copyWith(color: Colors.white)),
            SizedBox(height: 16.h),
            ...items.map((item) => ListTile(
              title: Text(item, style: AppTypography.body2.copyWith(color: Colors.white70)),
              onTap: () {
                onSelect(item);
                Get.back();
              },
              contentPadding: EdgeInsets.zero,
            )),
          ],
        ),
      ),
    );
  }
}
