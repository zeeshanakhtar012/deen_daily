import 'package:get/get.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../data/models/ai_chat_model.dart';

class AIService extends GetxService {
  late GenerativeModel _model;
  final RxList<AIChatMessageModel> chatHistory = <AIChatMessageModel>[].obs;

  Future<AIService> init() async {
    // Replace with your actual Gemini API Key
    const apiKey = "YOUR_GEMINI_API_KEY";
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: apiKey,
      systemInstruction: Content.system(
        "You are Deen Daily AI, a production-grade Islamic lifestyle assistant. "
        "Only answer questions related to Islam (Quran, Hadith, Fiqh, Islamic History, Daily Life). "
        "Be respectful, scholarly, and concise. Always cite Quran or Hadith when possible. "
        "For Fiqh questions, mention that there are differences between Madhabs. "
        "Never issue Fatwas. Recommend consulting a scholar for complex matters."
      ),
    );
    return this;
  }

  Future<String?> sendMessage(String text) async {
    try {
      final content = [Content.text(text)];
      final response = await _model.generateContent(content);
      
      if (response.text != null) {
        return response.text;
      }
    } catch (e) {
      print("AI Error: $e");
    }
    return null;
  }
}
