
import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../services/ollama_service.dart';

class ChatProvider with ChangeNotifier {
  final OllamaService _ollamaService = OllamaService();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;

  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;

  Future<void> sendMessage(String text, String model) async {
    if (text.isEmpty) return;

    // Add user message
    _addMessage(ChatMessage(content: text, role: MessageRole.user, timestamp: DateTime.now()));

    // Get AI response
    _setLoading(true);
    try {
      final response = await _ollamaService.sendMessage(model, text);
      _addMessage(ChatMessage(content: response, role: MessageRole.assistant, timestamp: DateTime.now()));
    } catch (e) {
      _addMessage(ChatMessage(content: 'Error: Could not get response from AI.', role: MessageRole.assistant, timestamp: DateTime.now()));
    }
    _setLoading(false);
  }

  void _addMessage(ChatMessage message) {
    _messages.add(message);
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
