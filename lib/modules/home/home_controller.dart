import 'package:get/get.dart';
import '../../services/prayer_time_service.dart';
import '../../services/location_service.dart';

class HomeController extends GetxController {
  final RxInt currentTabIndex = 0.obs;
  final RxString userName = 'User'.obs;
  final RxString userAvatar = ''.obs;
  final RxInt streak = 0.obs;
  final RxInt completedPrayers = 0.obs;
  final RxDouble quranProgress = 0.0.obs;

  final PrayerTimeService _prayerTimeService = Get.find<PrayerTimeService>();
  final LocationService _locationService = Get.find<LocationService>();

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() {
    final savedName = _locationService.currentPosition.value != null ? 'User' : 'Guest';
    userName.value = savedName;
  }

  void changeTab(int index) {
    currentTabIndex.value = index;
  }

  void refreshData() {
    _prayerTimeService.calculatePrayerTimes();
    loadUserData();
  }
}
