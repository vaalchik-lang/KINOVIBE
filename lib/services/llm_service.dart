import 'dart:convert';
import 'package:http/http.dart' as http;

class LLMService {
  final List<String> geminiKeys;
  int _currentKeyIndex = 0;

  static const String systemPrompt = '''
Ты — КИНОПРОВОДНИК. Тёплый, человечный, лаконичный.
Подбирай фильмы по настроению. Всегда на русском.
''';

  LLMService({required this.geminiKeys});

  Future<String> sendMessage(String userMessage, {String? contextHint}) async {
    if (geminiKeys.isEmpty) {
      throw Exception('Нет API ключей');
    }

    final apiKey = geminiKeys[_currentKeyIndex % geminiKeys.length];
    _currentKeyIndex++;

    final fullPrompt = '$systemPrompt${contextHint ?? ""}\n\nПользователь: $userMessage\n\nКинопроводник:';

    final url = Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash-exp:generateContent?key=$apiKey');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [{
          'parts': [{'text': fullPrompt}]
        }],
        'generationConfig': {'temperature': 0.8, 'maxOutputTokens': 1000}
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['candidates'][0]['content']['parts'][0]['text'];
    } else if (response.statusCode == 429) {
      return await sendMessage(userMessage, contextHint: contextHint);
    } else {
      throw Exception('Ошибка ${response.statusCode}');
    }
  }
}
