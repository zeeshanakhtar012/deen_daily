import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/services.dart';
import '../../data/models/tasbeeh_model.dart';

class TasbeehController extends GetxController {
  final RxInt count = 0.obs;
  final RxInt target = 33.obs;
  final RxString selectedDhikr = "SubhanAllah".obs;
  final RxList<String> commonDhikrs = ["SubhanAllah", "Alhamdulillah", "Allahu Akbar", "La Ilaha IllAllah"].obs;

  @override
  void onInit() {
    super.onInit();
    // Load last session or settings if needed
  }

  void increment() {
    count.value++;
    HapticFeedback.mediumImpact();
    if (count.value == target.value) {
      HapticFeedback.vibrate();
      Get.snackbar("Target Reached", "MashaAllah! You have completed $target repetitions.", snackPosition: SnackPosition.BOTTOM);
    }
  }

  void reset() {
    count.value = 0;
  }

  void setTarget(int value) {
    target.value = value;
    reset();
  }

  void selectDhikr(String dhikr) {
    selectedDhikr.value = dhikr;
    reset();
  }
}
