import 'package:get/get.dart';
import '../../../domain/repositories/hadith_repository.dart';
import '../../data/models/hadith_model.dart';

class HadithController extends GetxController {
  final HadithRepository _repository = Get.find<HadithRepository>();

  final RxList<HadithModel> dailyHadiths = <HadithModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDailyHadiths();
  }

  Future<void> fetchDailyHadiths() async {
    try {
      isLoading.value = true;
      final result = await _repository.getDailyHadiths();
      dailyHadiths.assignAll(result);
    } finally {
      isLoading.value = false;
    }
  }
}
