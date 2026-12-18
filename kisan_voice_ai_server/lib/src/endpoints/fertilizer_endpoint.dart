import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/fertilizer_engine.dart';
import '../services/gnani_service.dart';

class FertilizerEndpoint extends Endpoint {
  /// ਫਸਲ ਅਤੇ ਏਕੜਾਂ ਦੇ ਹਿਸਾਬ ਨਾਲ ਖਾਦ ਦੀ ਯੋਜਨਾ ਬਣਾਉਂਦਾ ਹੈ।
  /// Gnani TTS ਨਾਲ ਆਡੀਓ ਵੀ ਬਣਾਉਂਦਾ ਹੈ। Gnani ਫੇਲ੍ਹ ਹੋਵੇ ਜਾਂ ਕੁੰਜੀ ਨਾ ਹੋਵੇ ਤਾਂ
  /// audio null ਜਾਂਦੀ ਹੈ ਅਤੇ ਐਪ ਫ਼ੋਨ ਦੀ ਆਵਾਜ਼ ਵਿੱਚ replyText ਬੋਲ ਦਿੰਦੀ ਹੈ।
  Future<FertilizerPlan> plan(
    Session session,
    SoilWeatherInput input,
    String cropKey,
    double acres,
    String language,
  ) async {
    _validate(input, acres);

    final lang = FertilizerEngine.supportedLanguages.contains(language)
        ? language
        : 'en';

    final result = FertilizerEngine.plan(
      input: input,
      cropKey: cropKey,
      acres: acres,
      language: lang,
    );

    // ਬੋਲਣ ਵਾਲੀ ਆਡੀਓ (ਵਿਕਲਪਿਕ)
    final apiKey = session.passwords['gnaniApiKey'];
    if (apiKey != null && apiKey.isNotEmpty) {
      try {
        final g = await GnaniService(apiKey).synthesize(result.replyText, lang);
        result.audio = ByteData.view(
          g.bytes.buffer,
          g.bytes.offsetInBytes,
          g.bytes.lengthInBytes,
        );
        result.audioMimeType = g.mimeType;
      } catch (e) {
        session.log('Gnani TTS failed (fertilizer): $e',
            level: LogLevel.warning);
      }
    } else {
      session.log('gnaniApiKey missing in passwords.yaml',
          level: LogLevel.warning);
    }

    return result;
  }

  void _validate(SoilWeatherInput i, double acres) {
    void check(String name, double v, double min, double max) {
      if (v.isNaN || v < min || v > max) {
        throw ArgumentError('$name must be between $min and $max (got $v)');
      }
    }

    check('nitrogen', i.nitrogen, 0, 400);
    check('phosphorus', i.phosphorus, 0, 200);
    check('potassium', i.potassium, 0, 300);
    check('acres', acres, 0.1, 500);
  }
}