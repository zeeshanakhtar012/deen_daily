import 'package:get/get.dart';
import '../../services/location_service.dart';
import '../auth/controllers/auth_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();
  final LocationService _locationService = Get.find<LocationService>();

  final Rxn<User> user = Rxn<User>();
  final RxString locationName = "Detecting...".obs;
  
  final RxBool pushNotifications = true.obs;
  final RxBool dailyReminders = true.obs;
  final RxString selectedLanguage = 'English'.obs;

  @override
  void onInit() {
    super.onInit();
    user.value = _authController.user.value;
    // Listen to user changes if needed
    ever(_authController.user, (User? u) => user.value = u);
    
    // In a real app, reverse geocode the lat/lng here
    locationName.value = "New York, USA"; // Placeholder
  }

  void togglePushNotifications(bool value) {
    pushNotifications.value = value;
  }

  void toggleDailyReminders(bool value) {
    dailyReminders.value = value;
  }

  void changeLanguage(String lang) {
    selectedLanguage.value = lang;
    // Real implementation would use EasyLocalization or GetX locales
  }

  Future<void> logout() async {
    await _authController.logout();
    Get.offAllNamed('/login');
  }
}
