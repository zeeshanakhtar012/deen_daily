import 'package:get/get.dart';
import 'audio_service.dart';

class AdhanService extends GetxService {
  final AudioService _audioService = Get.find<AudioService>();

  final RxBool isAdhanPlaying = false.obs;
  final RxString currentAdhan = ''.obs;

  Future<AdhanService> init() async {
    return this;
  }

  List<String> get availableAdhanTypes => ['makkah', 'madinah', 'mishary', 'default'];

  Future<void> playAdhan([String type = 'default']) async {
    try {
      currentAdhan.value = type;
      isAdhanPlaying.value = true;
      await _audioService.playAdhan(type);
    } catch (e) {
      print("Error playing adhan: $e");
      isAdhanPlaying.value = false;
    }
  }

  Future<void> stopAdhan() async {
    await _audioService.stop();
    isAdhanPlaying.value = false;
    currentAdhan.value = '';
  }

  Future<void> previewAdhan(String type) async {
    await stopAdhan();
    await playAdhan(type);
  }
}
