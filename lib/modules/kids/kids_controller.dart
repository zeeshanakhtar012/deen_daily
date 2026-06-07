import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class KidsStory {
  final String id;
  final String title;
  final String illustrationAsset;
  final List<String> pages;
  final String audioUrl;

  KidsStory({required this.id, required this.title, required this.illustrationAsset, required this.pages, required this.audioUrl});
}

class KidsController extends GetxController {
  final RxString selectedSection = 'stories'.obs;
  final RxList<KidsStory> stories = <KidsStory>[].obs;
  final RxInt quizScore = 0.obs;
  final RxInt currentStoryIndex = 0.obs;
  final RxInt currentPageIndex = 0.obs;
  final RxBool isPlayingNasheed = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadStories();
    loadQuiz();
  }

  void selectSection(String section) {
    selectedSection.value = section;
  }

  void loadStories() {
    stories.assignAll([
      KidsStory(
        id: '1',
        title: 'The Brave Little Muslim',
        illustrationAsset: 'assets/images/kids/story_1.png',
        pages: [
          'Once upon a time, there was a brave little boy named Ahmad.',
          'Ahmad loved to go to the masjid with his father every day.',
          'One day, he helped an old man find his way home.',
          'The old man smiled and said, "JazakAllah Khair, young man!"',
          'Ahmad felt happy and promised to always help others.',
        ],
        audioUrl: 'audio/kids/story_1.mp3',
      ),
      KidsStory(
        id: '2',
        title: 'The Honest Merchant',
        illustrationAsset: 'assets/images/kids/story_2.png',
        pages: [
          'In a busy market, there lived a merchant named Hassan.',
          'Hassan always told the truth about his goods.',
          'People trusted him because he never cheated anyone.',
          'The Prophet Muhammad (PBUH) said honesty leads to Paradise.',
          'Hassan\'s shop became the most successful in the market.',
        ],
        audioUrl: 'audio/kids/story_2.mp3',
      ),
    ]);
  }

  void loadQuiz() {
    quizScore.value = 0;
  }

  void answerQuiz(int answerIndex) {
    quizScore.value += answerIndex == 0 ? 10 : 0;
  }

  void playNasheed(String id) {
    isPlayingNasheed.value = !isPlayingNasheed.value;
  }

  void nextStory() {
    if (currentStoryIndex.value < stories.length - 1) {
      currentStoryIndex.value++;
      currentPageIndex.value = 0;
    }
  }

  void previousStory() {
    if (currentStoryIndex.value > 0) {
      currentStoryIndex.value--;
      currentPageIndex.value = 0;
    }
  }

  void nextPage() {
    final pages = stories[currentStoryIndex.value].pages;
    if (currentPageIndex.value < pages.length - 1) {
      currentPageIndex.value++;
    }
  }

  void previousPage() {
    if (currentPageIndex.value > 0) {
      currentPageIndex.value--;
    }
  }
}
