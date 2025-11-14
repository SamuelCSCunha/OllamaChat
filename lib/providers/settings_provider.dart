
import 'package:flutter/material.dart';

class SettingsProvider with ChangeNotifier {
  String _selectedModel = 'gemma3:1b';
  final List<String> _availableModels = ['gemma3:1b'];

  String get selectedModel => _selectedModel;
  List<String> get availableModels => _availableModels;

  void setSelectedModel(String model) {
    if (_availableModels.contains(model)) {
      _selectedModel = model;
      notifyListeners();
    }
  }
}
