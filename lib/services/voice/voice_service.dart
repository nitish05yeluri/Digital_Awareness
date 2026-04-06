import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';

class VoiceService {
  final SpeechToText _stt = SpeechToText();
  final FlutterTts _tts = FlutterTts();

  Future<void> speak(String text) async {
    await _tts.setLanguage("hi-IN"); // Hindi (Indian) for Farmers
    await _tts.speak(text);
  }

  Future<bool> startListening(Function(String) onResult) async {
    bool available = await _stt.initialize();
    if (available) {
      _stt.listen(onResult: (val) => onResult(val.recognizedWords));
    }
    return available;
  }

  void stopListening() {
    _stt.stop();
  }
}
