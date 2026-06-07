import 'package:get/get.dart';
import 'quran_controller.dart';
import '../../../domain/repositories/quran_repository.dart';
import '../../../data/repositories/quran_repository_impl.dart';

class QuranBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuranRepository>(() => QuranRepositoryImpl());
    Get.lazyPut<QuranController>(() => QuranController());
  }
}
