import 'package:flutter_tts/flutter_tts.dart';

/// ਫ਼ੋਨ ਦੀ ਆਪਣੀ ਬੋਲਣ ਵਾਲੀ ਆਵਾਜ਼ (on-device text-to-speech)।
/// ਇਹ ਹਮੇਸ਼ਾ ਚੱਲਣ ਵਾਲਾ fallback ਹੈ, ਤਾਂ ਜੋ ਇੰਟਰਨੈੱਟ ਜਾਂ Gnani ਦੀ
/// ਦਿੱਕਤ ਹੋਣ 'ਤੇ ਵੀ ਡੈਮੋ ਨਾ ਰੁਕੇ।
/// Gnani ਦੀ ਆਡੀਓ ਪਲੇਬੈਕ Step 4 ਵਿੱਚ ਜੁੜੇਗੀ।
class SpeechService {
  final FlutterTts _tts = FlutterTts();

  static const Map<String, String> _locales = {
    'en': 'en-IN',
    'hi': 'hi-IN',
    'pa': 'pa-IN',
  };

  /// [text] ਨੂੰ ਚੁਣੀ ਹੋਈ ਭਾਸ਼ਾ [lang] ('pa' | 'hi' | 'en') ਵਿੱਚ ਬੋਲਦੀ ਹੈ।
  Future<void> speak(String text, String lang) async {
    await _tts.stop();
    await _tts.setLanguage(_locales[lang] ?? 'en-IN');
    await _tts.setSpeechRate(0.45); // ਥੋੜ੍ਹੀ ਹੌਲੀ, ਤਾਂ ਜੋ ਸਾਫ਼ ਸੁਣੇ
    await _tts.speak(text);
  }

  Future<void> stop() => _tts.stop();
} 