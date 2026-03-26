import 'package:flutter_tts/flutter_tts.dart';
import 'package:vibration/vibration.dart';

class FeedbackManager {
  static final FlutterTts _tts = FlutterTts();

  // 1. init (call at main.dart)
  static Future<void> init() async {
    await _tts.setLanguage("ko-KR");
    await _tts.setSpeechRate(0.6);
    await _tts.setPitch(1.0);
  }

  // 2. integ (tts + haptic)
  static Future<void> ttsPlusHaptic(
    String message, {
    int intensity = 128,
  }) async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate(duration: 500, intensities: [intensity]);
    }
    // tts (stop & speak)
    await _tts.stop();
    await _tts.speak(message);
  }

  // 3. tts only
  static Future<void> justTts(String message, {int intensity = 128}) async {
    await _tts.stop();
    await _tts.speak(message);
  }

  // 4. vibration only
  static void justVibrate() {
    Vibration.vibrate(duration: 500, intensities: [200]);
  }
}
