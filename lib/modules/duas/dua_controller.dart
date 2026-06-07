import 'package:get/get.dart';
import '../../../domain/repositories/dua_repository.dart';
import '../../data/models/dua_model.dart';

class DuaController extends GetxController {
  final DuaRepository _repository = Get.find<DuaRepository>();

  final RxList<String> categories = <String>[].obs;
  final RxList<DuaModel> categoryDuas = <DuaModel>[].obs;
  final RxString selectedCategory = "".obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    final cats = await _repository.getCategories();
    categories.assignAll(cats);
    if (cats.isNotEmpty) {
      selectCategory(cats.first);
    }
  }

  Future<void> selectCategory(String category) async {
    selectedCategory.value = category;
    isLoading.value = true;
    try {
      final duas = await _repository.getDuasByCategory(category);
      categoryDuas.assignAll(duas);
    } finally {
      isLoading.value = false;
    }
  }
}
