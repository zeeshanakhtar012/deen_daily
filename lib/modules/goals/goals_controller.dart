import 'package:get/get.dart';

class AchievementModel {
  final String id;
  final String title;
  final String description;
  final String icon; // Path or identifier
  final bool isUnlocked;
  final int progress;
  final int total;

  AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.isUnlocked = false,
    required this.progress,
    required this.total,
  });
}

class GoalsController extends GetxController {
  final RxList<AchievementModel> achievements = <AchievementModel>[].obs;
  
  // Daily goals
  final RxInt quranReadingGoal = 20.obs; // mins
  final RxInt quranReadingProgress = 12.obs; // mins
  
  final RxInt dhikrGoal = 100.obs;
  final RxInt dhikrProgress = 33.obs;

  @override
  void onInit() {
    super.onInit();
    loadAchievements();
  }

  void loadAchievements() {
    // In a real app, this would be fetched from Firestore/Hive
    achievements.assignAll([
      AchievementModel(
        id: '1',
        title: 'Early Bird',
        description: 'Pray Fajr on time for 7 consecutive days.',
        icon: '🌅',
        isUnlocked: true,
        progress: 7,
        total: 7,
      ),
      AchievementModel(
        id: '2',
        title: 'Quran Voyager',
        description: 'Read Quran for 30 consecutive days.',
        icon: '📖',
        isUnlocked: false,
        progress: 14,
        total: 30,
      ),
      AchievementModel(
        id: '3',
        title: 'Dhikr Master',
        description: 'Complete 10,000 Tasbeehs.',
        icon: '📿',
        isUnlocked: false,
        progress: 4500,
        total: 10000,
      ),
    ]);
  }
}
