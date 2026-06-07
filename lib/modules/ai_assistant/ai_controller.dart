import 'package:get/get.dart';
import '../../../services/ai_service.dart';
import '../../../data/models/ai_chat_model.dart';

class AIController extends GetxController {
  final AIService _aiService = Get.find<AIService>();

  final RxList<AIChatMessageModel> messages = <AIChatMessageModel>[].obs;
  final RxBool isLoading = false.obs;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMessage = AIChatMessageModel(
      content: text,
      role: 'user',
      timestamp: DateTime.now(),
    );
    messages.add(userMessage);

    try {
      isLoading.value = true;
      final response = await _aiService.sendMessage(text);
      
      if (response != null) {
        messages.add(AIChatMessageModel(
          content: response,
          role: 'model',
          timestamp: DateTime.now(),
        ));
      } else {
        Get.snackbar("Error", "Failed to get response from AI");
      }
    } finally {
      isLoading.value = false;
    }
  }

  void clearChat() {
    messages.clear();
  }
}
