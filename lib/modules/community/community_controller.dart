import 'package:get/get.dart';

class CommunityPost {
  final String id;
  final String authorName;
  final String? authorAvatar;
  final String content;
  final String type;
  final DateTime timestamp;
  final int likes;
  final List<String> comments;
  final bool isLiked;

  CommunityPost({
    required this.id,
    required this.authorName,
    this.authorAvatar,
    required this.content,
    required this.type,
    required this.timestamp,
    this.likes = 0,
    this.comments = const [],
    this.isLiked = false,
  });
}

class CommunityController extends GetxController {
  final RxList<CommunityPost> posts = <CommunityPost>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    isLoading.value = true;
    // TODO: Fetch from repository/API
    isLoading.value = false;
  }

  void createPost(String content, String type) {
    // TODO: Create post via repository/API
  }

  void likePost(String id) {
    final index = posts.indexWhere((p) => p.id == id);
    if (index == -1) return;
    // TODO: Toggle like via repository/API
  }

  void addComment(String postId, String comment) {
    // TODO: Add comment via repository/API
  }
}
