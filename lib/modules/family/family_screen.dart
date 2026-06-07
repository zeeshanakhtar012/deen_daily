import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../routes/app_routes.dart';
import 'family_controller.dart';

class FamilyScreen extends GetView<FamilyController> {
  const FamilyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("My Family", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != Routes.HOME,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFamilyHeader(),
            SizedBox(height: 24.h),
            Text("Members", style: AppTypography.h2.copyWith(color: Colors.white)),
            SizedBox(height: 12.h),
            _buildMembersGrid(),
            SizedBox(height: 24.h),
            Text("Progress", style: AppTypography.h2.copyWith(color: Colors.white)),
            SizedBox(height: 12.h),
            _buildProgressCards(),
            SizedBox(height: 24.h),
            Text("Family Goals", style: AppTypography.h2.copyWith(color: Colors.white)),
            SizedBox(height: 12.h),
            _buildFamilyGoals(),
          ],
        ),
      ),
    );
  }

  Widget _buildFamilyHeader() {
    return GlassCard(
      child: Row(
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.family_restroom, color: Colors.white, size: 28),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => Text(
                  controller.familyName.value.isEmpty ? "My Family" : controller.familyName.value,
                  style: AppTypography.h3.copyWith(color: Colors.white),
                )),
                SizedBox(height: 4.h),
                Obx(() => Text(
                  "Code: ${controller.familyCode.value.isEmpty ? "------" : controller.familyCode.value}",
                  style: AppTypography.body2.copyWith(color: AppColors.primary),
                )),
              ],
            ),
          ),
          const Icon(Icons.share_outlined, color: Colors.white38),
        ],
      ),
    );
  }

  Widget _buildMembersGrid() {
    return Obx(() {
      if (controller.members.isEmpty) {
        return GlassCard(
          child: Center(
            child: Text(
              "No members yet. Invite your family!",
              style: AppTypography.body2.copyWith(color: Colors.white54),
            ),
          ),
        );
      }
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.6,
          mainAxisSpacing: 12.h,
          crossAxisSpacing: 12.w,
        ),
        itemCount: controller.members.length,
        itemBuilder: (context, index) => _buildMemberCard(controller.members[index]),
      );
    });
  }

  Widget _buildMemberCard(FamilyMember member) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18.w,
            backgroundColor: AppColors.primary.withOpacity(0.3),
            child: Text(
              member.name.isNotEmpty ? member.name[0] : '?',
              style: AppTypography.body1.copyWith(color: AppColors.primary),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  member.name,
                  style: AppTypography.body2.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  member.role,
                  style: AppTypography.caption.copyWith(color: Colors.white38, fontSize: 10.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCards() {
    return Obx(() {
      final children = controller.members.where((m) => m.role == 'child').toList();
      if (children.isEmpty) {
        return GlassCard(
          child: Center(
            child: Text(
              "Add children to track their progress",
              style: AppTypography.body2.copyWith(color: Colors.white54),
            ),
          ),
        );
      }
      return Column(
        children: children.map((child) => Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 14.w,
                      backgroundColor: AppColors.gold.withOpacity(0.3),
                      child: Text(child.name[0], style: AppTypography.caption.copyWith(color: AppColors.gold)),
                    ),
                    SizedBox(width: 10.w),
                    Text(child.name, style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
                SizedBox(height: 12.h),
                _buildProgressRow("Prayer", child.prayerProgress, child.prayerTotal, AppColors.fajrColor, Icons.nightlight_round),
                SizedBox(height: 8.h),
                _buildProgressRow("Quran", child.quranPages, 30, AppColors.primary, Icons.menu_book),
                SizedBox(height: 8.h),
                _buildProgressRow("Duas", child.duasRecited, 10, AppColors.gold, Icons.fingerprint),
              ],
            ),
          ),
        )).toList(),
      );
    });
  }

  Widget _buildProgressRow(String label, int progress, int total, Color color, IconData icon) {
    final percent = (progress / total).clamp(0.0, 1.0);
    return Row(
      children: [
        Icon(icon, size: 14, color: color),
        SizedBox(width: 8.w),
        SizedBox(width: 40.w, child: Text(label, style: AppTypography.caption.copyWith(color: Colors.white54))),
        SizedBox(width: 8.w),
        Expanded(
          child: LinearPercentIndicator(
            lineHeight: 6.h,
            percent: percent,
            backgroundColor: Colors.white10,
            progressColor: color,
            barRadius: const Radius.circular(3),
            padding: EdgeInsets.zero,
          ),
        ),
        SizedBox(width: 8.w),
        Text("$progress/$total", style: AppTypography.caption.copyWith(color: Colors.white38, fontSize: 10.sp)),
      ],
    );
  }

  Widget _buildFamilyGoals() {
    return Obx(() {
      if (controller.goals.isEmpty) {
        return GlassCard(
          child: Center(
            child: Text(
              "Set family goals to track together",
              style: AppTypography.body2.copyWith(color: Colors.white54),
            ),
          ),
        );
      }
      return Column(
        children: controller.goals.map((goal) => Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: GlassCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(goal.title, style: AppTypography.body2.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
                      SizedBox(height: 8.h),
                      LinearPercentIndicator(
                        lineHeight: 6.h,
                        percent: goal.progress.clamp(0.0, 1.0),
                        backgroundColor: Colors.white10,
                        progressColor: AppColors.primary,
                        barRadius: const Radius.circular(3),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                Text("${(goal.progress * 100).toInt()}%", style: AppTypography.body2.copyWith(color: AppColors.primary)),
              ],
            ),
          ),
        )).toList(),
      );
    });
  }
}


