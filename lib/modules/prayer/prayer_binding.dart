import 'package:get/get.dart';
import 'prayer_center_controller.dart';
import '../../../domain/repositories/prayer_repository.dart';
import '../../../data/repositories/prayer_repository_impl.dart';

class PrayerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PrayerRepository>(() => PrayerRepositoryImpl());
    Get.lazyPut<PrayerCenterController>(() => PrayerCenterController());
  }
}
