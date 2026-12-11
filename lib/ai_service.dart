import 'dart:convert';
import 'package:http/http.dart' as http;

class AiService {
  // Passed in at run time, never written in the code:
  //   flutter run --dart-define=AI_API_KEY=your_key_here
  static const _apiKey = String.fromEnvironment('AI_API_KEY');
  static const _model =
      String.fromEnvironment('AI_MODEL', defaultValue: 'gemini-3.8-flash');
  static const _baseUrl = 'https://generativelanguage.googleapis.com/v1beta';

  Future<String> ask(String prompt) async {
    if (_apiKey.isEmpty) {
      throw Exception('No API key. Run with --dart-define=AI_API_KEY=...');
    }

    final response = await http
        .post(
          Uri.parse('$_baseUrl/models/$_model:generateContent'),
          headers: {
            'Content-Type': 'application/json',
            'x-goog-api-key': _apiKey, // Gemini's header for the key
          },
          body: jsonEncode({
            'contents': [
              {
                'parts': [
                  {'text': prompt}
                ]
              }
            ]
          }),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 503 || response.statusCode == 429) {
      throw Exception('The model is busy (${response.statusCode}). '
          'Wait a moment and press Send again.');
    }
    if (response.statusCode != 200) {
      throw Exception('AI request failed (${response.statusCode})');
    }

    // Path to the answer: candidates[0].content.parts[0].text
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final candidates = data['candidates'] as List<dynamic>?;
    if (candidates == null || candidates.isEmpty) {
      throw Exception('The model returned no answer');
    }
    final parts = candidates[0]['content']['parts'] as List<dynamic>;
    return parts.map((p) => p['text'] as String? ?? '').join();
  }
}
