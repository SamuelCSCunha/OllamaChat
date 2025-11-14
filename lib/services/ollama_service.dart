
import 'dart:convert';
import 'package:http/http.dart' as http;

class OllamaService {
  final String _baseUrl = 'http://localhost:11434/api/chat';

  Future<String> sendMessage(String model, String message) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'model': model,
          'messages': [
            {'role': 'user', 'content': message}
          ],
          'stream': false,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['message']['content'];
      } else {
        return 'Error: ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      return 'Error connecting to Ollama: $e';
    }
  }
}
