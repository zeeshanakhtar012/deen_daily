import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../../../services/location_service.dart';

class MosqueModel {
  final String id;
  final String name;
  final LatLng location;
  final double distance;
  final String address;

  MosqueModel({required this.id, required this.name, required this.location, required this.distance, required this.address});
}

class MosqueFinderController extends GetxController {
  final LocationService _locationService = Get.find<LocationService>();

  final Rxn<LatLng> userLocation = Rxn<LatLng>();
  final RxList<MosqueModel> nearbyMosques = <MosqueModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initLocationAndFetch();
  }

  Future<void> _initLocationAndFetch() async {
    isLoading.value = true;
    try {
      await _locationService.updatePosition();
      final pos = _locationService.currentPosition.value;
      if (pos != null) {
        userLocation.value = LatLng(pos.latitude, pos.longitude);
        await _fetchNearbyMosques();
      } else {
        Get.snackbar("Error", "Could not get your location.");
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _fetchNearbyMosques() async {
    // In a real app, you would query Google Places API, Foursquare, or a custom backend here.
    // For this prototype, we'll generate some dummy data around the user's location.
    
    if (userLocation.value == null) return;
    
    final lat = userLocation.value!.latitude;
    final lng = userLocation.value!.longitude;

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    nearbyMosques.assignAll([
      MosqueModel(id: '1', name: 'Grand Central Mosque', location: LatLng(lat + 0.005, lng + 0.005), distance: 0.8, address: '123 Islamic Center Rd'),
      MosqueModel(id: '2', name: 'Al-Noor Masjid', location: LatLng(lat - 0.003, lng - 0.008), distance: 1.2, address: '45 Peace Ave'),
      MosqueModel(id: '3', name: 'Community Islamic Center', location: LatLng(lat + 0.01, lng - 0.002), distance: 2.5, address: '789 Faith Blvd'),
      MosqueModel(id: '4', name: 'Masjid Al-Huda', location: LatLng(lat - 0.008, lng + 0.004), distance: 3.1, address: '321 Harmony St'),
    ]);
    
    // Sort by distance
    nearbyMosques.sort((a, b) => a.distance.compareTo(b.distance));
  }
}
