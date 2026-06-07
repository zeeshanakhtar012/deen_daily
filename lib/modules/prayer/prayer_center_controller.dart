import 'package:get/get.dart';
import '../../../domain/repositories/prayer_repository.dart';
import '../../data/models/prayer_log_model.dart';
import '../../../services/prayer_time_service.dart';

class PrayerCenterController extends GetxController {
  final PrayerRepository _repository = Get.find<PrayerRepository>();
  final PrayerTimeService _prayerTimeService = Get.find<PrayerTimeService>();

  final RxList<PrayerLogModel> todayLogs = <PrayerLogModel>[].obs;
  final RxMap<String, int> qazaCounts = <String, int>{}.obs;
  final RxInt selectedTabIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTodayLogs();
    fetchQazaCounts();
  }

  void changeTab(int index) {
    selectedTabIndex.value = index;
  }

  Future<void> fetchTodayLogs() async {
    final logs = await _repository.getLogsForDate(DateTime.now());
    todayLogs.assignAll(logs);
  }

  Future<void> fetchQazaCounts() async {
    final counts = await _repository.getQazaCount();
    qazaCounts.assignAll(counts);
  }

  Future<void> togglePrayer(String prayerName) async {
    final existingIndex = todayLogs.indexWhere((l) => l.prayerName == prayerName);
    
    if (existingIndex != -1) {
      final log = todayLogs[existingIndex];
      final updatedLog = log.copyWith(isCompleted: !log.isCompleted);
      await _repository.logPrayer(updatedLog);
      todayLogs[existingIndex] = updatedLog;
    } else {
      final newLog = PrayerLogModel(
        prayerName: prayerName,
        date: DateTime.now(),
        isCompleted: true,
        completedAt: DateTime.now(),
      );
      await _repository.logPrayer(newLog);
      todayLogs.add(newLog);
    }
  }

  Future<void> updateQaza(String prayerName, int change) async {
    await _repository.updateQaza(prayerName, change);
    await fetchQazaCounts();
  }

  bool isPrayerCompleted(String prayerName) {
    return todayLogs.any((l) => l.prayerName == prayerName && l.isCompleted);
  }
}
