import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LocationService extends GetxService {
  final Rxn<Position> currentPosition = Rxn<Position>();
  final RxString cityName = "Loading...".obs;

  Future<LocationService> init() async {
    await _restorePosition();
    return this;
  }

  Future<void> _restorePosition() async {
    final box = Hive.box('settings');
    final lat = box.get('lat');
    final lon = box.get('lon');
    if (lat != null && lon != null) {
      currentPosition.value = Position(
        latitude: lat,
        longitude: lon,
        timestamp: DateTime.now(),
        accuracy: 0,
        altitude: 0,
        heading: 0,
        speed: 0,
        speedAccuracy: 0,
        altitudeAccuracy: 0,
        headingAccuracy: 0,
      );
    }
  }

  Future<bool> requestPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return false;
    }

    if (permission == LocationPermission.deniedForever) return false;
    return true;
  }

  Future<void> updatePosition() async {
    try {
      final hasPermission = await requestPermission();
      if (!hasPermission) return;

      final position = await Geolocator.getCurrentPosition();
      currentPosition.value = position;
      
      final box = Hive.box('settings');
      await box.put('lat', position.latitude);
      await box.put('lon', position.longitude);
    } catch (e) {
      print("Error updating position: $e");
    }
  }
}
