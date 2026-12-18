import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

/// ਕਿਸਾਨ ਦੀ ਆਵਾਜ਼ ਰਿਕਾਰਡ ਕਰਦੀ ਹੈ।
/// 16 kHz, mono, WAV ਫਾਰਮੈਟ ਵਿੱਚ, ਜੋ ਬੋਲੀ ਪਛਾਣ (speech-to-text) ਲਈ ਆਮ ਤੌਰ 'ਤੇ ਠੀਕ ਰਹਿੰਦਾ ਹੈ।
/// Gnani ਨੂੰ ਕਿਹੜਾ ਫਾਰਮੈਟ ਚਾਹੀਦਾ ਹੈ, ਇਹ Step 4 ਵਿੱਚ docs ਵੇਖ ਕੇ ਪੱਕਾ ਕਰਾਂਗੇ।
class AudioRecorderService {
  final AudioRecorder _rec = AudioRecorder();

  /// ਰਿਕਾਰਡਿੰਗ ਸ਼ੁਰੂ ਕਰਦੀ ਹੈ।
  /// ਮਾਈਕ ਦੀ ਇਜਾਜ਼ਤ ਨਾ ਮਿਲੇ ਤਾਂ false ਮਿਲਦਾ ਹੈ।
  Future<bool> start() async {
    if (!await _rec.hasPermission()) return false;

    var path = ''; // Chrome (web) ਵਿੱਚ path ਦੀ ਲੋੜ ਨਹੀਂ
    if (!kIsWeb) {
      final dir = await getTemporaryDirectory();
      path = '${dir.path}/kisan_question.wav';
    }

    await _rec.start(
      const RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
      ),
      path: path,
    );
    return true;
  }

  /// ਰਿਕਾਰਡਿੰਗ ਰੋਕ ਕੇ ਫਾਈਲ ਦਾ ਰਸਤਾ ਦਿੰਦੀ ਹੈ
  /// (Chrome ਵਿੱਚ ਇਹ blob URL ਹੁੰਦਾ ਹੈ)।
  Future<String?> stop() => _rec.stop();

  Future<void> dispose() => _rec.dispose();
}