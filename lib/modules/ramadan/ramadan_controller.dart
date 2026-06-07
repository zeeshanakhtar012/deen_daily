import 'package:get/get.dart';

class RamadanController extends GetxController {
  final RxInt ramadanDay = 1.obs;
  final RxBool isRamadan = true.obs;
  final RxString sehriTime = '04:30 AM'.obs;
  final RxString iftarTime = '06:45 PM'.obs;
  final RxBool sehriDone = false.obs;
  final RxBool iftarDone = false.obs;
  final RxDouble quranGoal = 30.0.obs;
  final RxDouble quranProgress = 12.0.obs;
  final RxDouble charityGoal = 500.0.obs;
  final RxDouble charityProgress = 200.0.obs;
  final RxString journalEntry = ''.obs;
  final RxBool isLastTenNights = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadRamadanData();
    _checkLastTenNights();
  }

  void loadRamadanData() {
    ramadanDay.value = 15;
    isLastTenNights.value = ramadanDay.value >= 21;
  }

  void _checkLastTenNights() {
    isLastTenNights.value = ramadanDay.value >= 21;
  }

  void logSehri() {
    sehriDone.value = !sehriDone.value;
  }

  void logIftar() {
    iftarDone.value = !iftarDone.value;
  }

  void updateQuranProgress(int pages) {
    quranProgress.value += pages;
    if (quranProgress.value > quranGoal.value) {
      quranProgress.value = quranGoal.value;
    }
  }

  void updateCharity(double amount) {
    charityProgress.value += amount;
    if (charityProgress.value > charityGoal.value) {
      charityProgress.value = charityGoal.value;
    }
  }

  void saveJournalEntry(String text) {
    journalEntry.value = text;
    Get.snackbar('Journal Saved', 'Your entry has been saved.', snackPosition: SnackPosition.BOTTOM);
  }

  Duration get sehriCountdown {
    return const Duration(hours: 8, minutes: 45);
  }

  Duration get iftarCountdown {
    return const Duration(hours: 2, minutes: 15);
  }
}
