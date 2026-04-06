import 'package:flutter/material.dart';
import '../services/voice/voice_service.dart';

class AppProvider with ChangeNotifier {
  final VoiceService _voiceService = VoiceService();
  bool _isOffline = false;
  bool _isListening = false;
  String _voiceIntentText = "";
  int _selectedTabIndex = 0;
  
  bool get isOffline => _isOffline;
  bool get isListening => _isListening;
  String get voiceIntentText => _voiceIntentText;
  int get selectedTabIndex => _selectedTabIndex;
  
  void setOffline(bool val) {
    _isOffline = val;
    notifyListeners();
  }
  
  void setListening(bool val) {
    _isListening = val;
    if (_isListening) {
      _voiceService.startListening((text) {
        _voiceIntentText = text;
        notifyListeners();
      });
    } else {
      _voiceService.stopListening();
      _processVoiceCommand(_voiceIntentText);
    }
    notifyListeners();
  }
  
  void setVoiceText(String val) {
    _voiceIntentText = val;
    notifyListeners();
  }

  void setTabIndex(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  Future<void> _processVoiceCommand(String text) async {
    final lowerText = text.toLowerCase();
    
    // 1. Navigation intents
    if (lowerText.contains('mandi') || lowerText.contains('market') || lowerText.contains('bazaar')) {
      setTabIndex(3);
      await _voiceService.speak("Opening market prices");
    } 
    else if (lowerText.contains('weather') || lowerText.contains('mausam')) {
      setTabIndex(1);
      await _voiceService.speak("Showing today's weather forecast");
    }
    else if (lowerText.contains('crop') || lowerText.contains('khet')) {
      setTabIndex(2);
      await _voiceService.speak("Opening your crops list");
    }
    // 2. Query intents (Simple mock responses for now)
    else if (lowerText.contains('wheat') || lowerText.contains('gehun')) {
      await _voiceService.speak("Wheat price in Chandigarh is 2180 rupees per quintal");
    }
    else if (text.isNotEmpty) {
      await _voiceService.speak("I didn't quite get that, please try saying 'mandi' or 'weather'");
    }
  }
}
