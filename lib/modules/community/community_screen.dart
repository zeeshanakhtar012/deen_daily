import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/glass_card.dart';
import '../../../widgets/common/shimmer_loader.dart';
import '../../../routes/app_routes.dart';
import 'community_controller.dart';

class CommunityScreen extends GetView<CommunityController> {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Community", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: Get.currentRoute != '/home',
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white38),
            onPressed: controller.fetchPosts,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildPostCreationCard(),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return _buildLoadingShimmer();
              }
              if (controller.posts.isEmpty) {
                return Center(
                  child: Text(
                    "No posts yet. Be the first to share!",
                    style: AppTypography.body1.copyWith(color: Colors.white54),
                  ),
                );
              }
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                itemCount: controller.posts.length,
                itemBuilder: (context, index) => _buildPostCard(controller.posts[index]),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildPostCreationCard() {
    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        children: [
          TextField(
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Share something with the community...",
              hintStyle: AppTypography.body2.copyWith(color: Colors.white38),
              border: InputBorder.none,
              filled: true,
              fillColor: Colors.white.withOpacity(0.05),
              contentPadding: EdgeInsets.all(12.w),
            ),
            style: AppTypography.body2.copyWith(color: Colors.white),
          ),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _typeChip("Question", Icons.help_outline),
                  SizedBox(width: 8.w),
                  _typeChip("Share", Icons.share_outlined),
                  SizedBox(width: 8.w),
                  _typeChip("Event", Icons.event_outlined),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text("Post", style: AppTypography.button.copyWith(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _typeChip(String label, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.white54),
          SizedBox(width: 4.w),
          Text(label, style: AppTypography.caption.copyWith(color: Colors.white54)),
        ],
      ),
    );
  }

  Widget _buildPostCard(CommunityPost post) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16.w,
                backgroundColor: AppColors.primary.withOpacity(0.3),
                child: Text(
                  post.authorName.isNotEmpty ? post.authorName[0] : '?',
                  style: AppTypography.caption.copyWith(color: AppColors.primary),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.authorName,
                      style: AppTypography.body2.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      _timeAgo(post.timestamp),
                      style: AppTypography.caption.copyWith(color: Colors.white38, fontSize: 10.sp),
                    ),
                  ],
                ),
              ),
              _postTypeBadge(post.type),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            post.content,
            style: AppTypography.body2.copyWith(color: Colors.white70),
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              GestureDetector(
                onTap: () => controller.likePost(post.id),
                child: Row(
                  children: [
                    Icon(
                      post.isLiked ? Icons.favorite : Icons.favorite_outline,
                      size: 18,
                      color: post.isLiked ? AppColors.error : Colors.white38,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      '${post.likes}',
                      style: AppTypography.caption.copyWith(color: Colors.white38),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 20.w),
              Row(
                children: [
                  const Icon(Icons.comment_outlined, size: 18, color: Colors.white38),
                  SizedBox(width: 4.w),
                  Text(
                    '${post.comments.length}',
                    style: AppTypography.caption.copyWith(color: Colors.white38),
                  ),
                ],
              ),
            ],
          ),
          if (post.comments.isNotEmpty) ...[
            SizedBox(height: 8.h),
            const Divider(color: Colors.white10),
            ...post.comments.take(2).map((comment) => Padding(
              padding: EdgeInsets.only(bottom: 4.h),
              child: Text(
                comment,
                style: AppTypography.caption.copyWith(color: Colors.white54),
              ),
            )),
          ],
        ],
      ),
    );
  }

  Widget _postTypeBadge(String type) {
    Color color;
    switch (type.toLowerCase()) {
      case 'question': color = AppColors.info; break;
      case 'share': color = AppColors.success; break;
      case 'event': color = AppColors.warning; break;
      default: color = Colors.white38;
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        type,
        style: AppTypography.caption.copyWith(color: color, fontSize: 10.sp),
      ),
    );
  }

  Widget _buildLoadingShimmer() {
    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: 4,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: 12.h),
        child: ShimmerLoader(width: double.infinity, height: 180.h),
      ),
    );
  }

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}


