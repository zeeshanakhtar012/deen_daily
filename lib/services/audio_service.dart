import 'package:just_audio/just_audio.dart';
import 'package:get/get.dart';

class AudioService extends GetxService {
  late final AudioPlayer _player;

  final RxBool isPlaying = false.obs;
  final RxString currentTrack = ''.obs;
  final Rx<Duration> position = Duration.zero.obs;
  final Rx<Duration> duration = Duration.zero.obs;

  Future<AudioService> init() async {
    _player = AudioPlayer();

    _player.playerStateStream.listen((state) {
      isPlaying.value = state.playing;
    });

    _player.positionStream.listen((pos) {
      position.value = pos;
    });

    _player.durationStream.listen((dur) {
      if (dur != null) duration.value = dur;
    });

    return this;
  }

  Future<void> playFromUrl(String url, {String? title}) async {
    try {
      currentTrack.value = title ?? url;
      await _player.setUrl(url);
      await _player.play();
    } catch (e) {
      print("Error playing from URL: $e");
    }
  }

  Future<void> playFromAsset(String assetPath) async {
    try {
      currentTrack.value = assetPath;
      await _player.setAsset(assetPath);
      await _player.play();
    } catch (e) {
      print("Error playing from asset: $e");
    }
  }

  Future<void> pause() async {
    await _player.pause();
  }

  Future<void> resume() async {
    await _player.play();
  }

  Future<void> stop() async {
    await _player.stop();
    currentTrack.value = '';
    position.value = Duration.zero;
    duration.value = Duration.zero;
  }

  Future<void> seekTo(Duration position) async {
    await _player.seek(position);
  }

  void setVolume(double volume) {
    _player.setVolume(volume);
  }

  void setSpeed(double speed) {
    _player.setSpeed(speed);
  }

  Future<void> playQuranVerse(int surah, int ayah, {String? reciter}) async {
    final reciterPath = reciter ?? 'abdul_basit';
    final url =
        'https://download.quranicaudio.com/quran/${reciterPath}/${surah.toString().padLeft(3, '0')}${ayah.toString().padLeft(3, '0')}.mp3';
    await playFromUrl(url, title: 'Surah $surah:$ayah');
  }

  Future<void> playAdhan(String adhanType) async {
    final url = 'https://download.quranicaudio.com/adhan/$adhanType.mp3';
    await playFromUrl(url, title: 'Adhan - $adhanType');
  }

  @override
  void onClose() {
    _player.dispose();
    super.onClose();
  }
}
