import 'package:get/get.dart';
import '../../../domain/repositories/quran_repository.dart';
import '../../../data/models/quran_model.dart';

class QuranController extends GetxController {
  final QuranRepository _repository = Get.find<QuranRepository>();

  final RxList<QuranSurahModel> surahList = <QuranSurahModel>[].obs;
  final RxList<QuranAyahModel> currentSurahAyahs = <QuranAyahModel>[].obs;
  final Rxn<QuranSurahModel> selectedSurah = Rxn<QuranSurahModel>();
  
  final RxBool isLoading = false.obs;
  final RxBool isReaderLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSurahList();
  }

  Future<void> fetchSurahList() async {
    try {
      isLoading.value = true;
      final result = await _repository.getSurahList();
      surahList.assignAll(result);
    } catch (e) {
      Get.snackbar("Error", "Failed to load Surah list");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadSurah(int surahNumber) async {
    try {
      isReaderLoading.value = true;
      selectedSurah.value = await _repository.getSurahDetail(surahNumber);
      final ayahs = await _repository.getSurahAyahs(surahNumber);
      currentSurahAyahs.assignAll(ayahs);
    } catch (e) {
      Get.snackbar("Error", "Failed to load Surah verses");
    } finally {
      isReaderLoading.value = false;
    }
  }
}
