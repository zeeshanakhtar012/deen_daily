import 'package:adhan/adhan.dart';
import 'package:get/get.dart';
import 'location_service.dart';

class PrayerTimeService extends GetxService {
  final LocationService _locationService = Get.find<LocationService>();

  final Rxn<PrayerTimes> prayerTimes = Rxn<PrayerTimes>();
  
  Future<PrayerTimeService> init() async {
    ever(_locationService.currentPosition, (_) => calculatePrayerTimes());
    calculatePrayerTimes();
    return this;
  }

  void calculatePrayerTimes() {
    final position = _locationService.currentPosition.value;
    if (position == null) return;

    final coordinates = Coordinates(position.latitude, position.longitude);
    final params = CalculationMethod.muslim_world_league.getParameters();
    params.madhab = Madhab.hanafi;

    prayerTimes.value = PrayerTimes.today(coordinates, params);
  }
}
