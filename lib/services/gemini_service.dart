import 'package:google_generative_ai/google_generative_ai.dart';

import '../config/gemini_config.dart';

class GeminiService {
  static final GenerativeModel _model = GenerativeModel(
    model: 'gemini-1.5-flash',
    apiKey: GeminiConfig.apiKey,
  );

  static Future<String> askAI(String prompt) async {
    try {
      final response = await _model.generateContent(
        [
          Content.text(prompt),
        ],
      );

      return response.text ?? "No response from Gemini.";
    } catch (e) {
      return "Error: $e";
    }
  }
}