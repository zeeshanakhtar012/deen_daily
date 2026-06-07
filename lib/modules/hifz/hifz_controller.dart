import 'package:get/get.dart';

class MemorizationPlan {
  final String id;
  final String surahName;
  final int totalVerses;
  final int memorizedVerses;
  final DateTime startDate;
  final DateTime? targetDate;

  MemorizationPlan({
    required this.id,
    required this.surahName,
    required this.totalVerses,
    this.memorizedVerses = 0,
    required this.startDate,
    this.targetDate,
  });
}

class HifzController extends GetxController {
  final RxDouble overallProgress = 0.0.obs;
  final RxList<MemorizationPlan> plans = <MemorizationPlan>[].obs;
  final RxInt dailyReviewCount = 0.obs;
  final RxInt streak = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadPlans();
  }

  void loadPlans() {
    // TODO: Load plans from repository/API
  }

  void createPlan(String surahName, int totalVerses, {DateTime? targetDate}) {
    // TODO: Create plan via repository/API
  }

  void startSession() {
    // TODO: Start a memorization session
  }

  void markVerseMemorized(int verseId) {
    // TODO: Mark verse memorized via repository/API
  }
}
