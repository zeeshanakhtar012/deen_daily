import 'dart:math' as math;
import 'package:get/get.dart';

class QiblaController extends GetxController {
  final RxDouble compassHeading = 0.0.obs;
  final RxDouble qiblaDirection = 0.0.obs;
  final RxBool isCalibrated = false.obs;
  final RxString cityName = 'Loading...'.obs;
  final RxDouble distanceToMakkah = 0.0.obs;

  static const double _makkahLat = 21.4225;
  static const double _makkahLon = 39.8262;

  @override
  void onInit() {
    super.onInit();
    initCompass();
  }

  void initCompass() {
    isCalibrated.value = false;
  }

  void calculateQibla(double lat, double lon) {
    final lat1 = lat * math.pi / 180;
    final lon1 = lon * math.pi / 180;
    final lat2 = _makkahLat * math.pi / 180;
    final lon2 = _makkahLon * math.pi / 180;

    final dLon = lon2 - lon1;
    final y = math.sin(dLon) * math.cos(lat2);
    final x = math.cos(lat1) * math.sin(lat2) - math.sin(lat1) * math.cos(lat2) * math.cos(dLon);
    var bearing = math.atan2(y, x) * 180 / math.pi;
    bearing = (bearing + 360) % 360;
    qiblaDirection.value = bearing;

    _calculateDistance(lat, lon);
  }

  void _calculateDistance(double lat, double lon) {
    const R = 6371.0;
    final lat1 = lat * math.pi / 180;
    final lon1 = lon * math.pi / 180;
    final lat2 = _makkahLat * math.pi / 180;
    final lon2 = _makkahLon * math.pi / 180;

    final dLat = lat2 - lat1;
    final dLon = lon2 - lon1;

    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1) * math.cos(lat2) * math.sin(dLon / 2) * math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    distanceToMakkah.value = R * c;
  }

  void calibrateCompass() {
    isCalibrated.value = true;
  }

  void updateHeading(double heading) {
    compassHeading.value = heading;
  }

  double get relativeQiblaAngle {
    return (qiblaDirection.value - compassHeading.value + 360) % 360;
  }
}
