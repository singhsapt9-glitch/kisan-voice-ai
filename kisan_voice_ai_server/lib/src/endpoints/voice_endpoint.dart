import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/crop_engine.dart';
import '../services/gnani_service.dart';

class VoiceEndpoint extends Endpoint {
  /// ਕਿਸਾਨ ਦੀ ਆਵਾਜ਼ ਲੈ ਕੇ: ਟੈਕਸਟ ਬਣਾਉਂਦਾ ਹੈ (Gnani STT), ਫਸਲ ਦੀ ਸਲਾਹ ਕੱਢਦਾ ਹੈ,
  /// ਛੋਟਾ ਬੋਲਣ ਵਾਲਾ ਜਵਾਬ ਬਣਾਉਂਦਾ ਹੈ, Gnani TTS ਨਾਲ ਆਡੀਓ ਬਣਾਉਂਦਾ ਹੈ ਅਤੇ ਸਭ ਕੁਝ ਸੇਵ ਕਰਦਾ ਹੈ।
  ///
  /// Gnani ਦੇ ਕਿਸੇ ਵੀ ਪੜਾਅ 'ਤੇ ਗਲਤੀ ਆਵੇ ਤਾਂ ਵੀ ਸਲਾਹ ਮਿਲਦੀ ਹੈ:
  /// STT ਫੇਲ੍ਹ ਹੋਵੇ ਤਾਂ ਸਕਰੀਨ ਦੀਆਂ ਕੀਮਤਾਂ ਵਰਤੀਆਂ ਜਾਂਦੀਆਂ ਹਨ,
  /// TTS ਫੇਲ੍ਹ ਹੋਵੇ ਤਾਂ audio null ਜਾਂਦੀ ਹੈ ਅਤੇ ਐਪ ਫ਼ੋਨ ਦੀ ਆਵਾਜ਼ ਵਿੱਚ ਬੋਲਦੀ ਹੈ।
  Future<VoiceReply> askByVoice(
    Session session,
    ByteData audio,
    String language,
    SoilWeatherInput input,
    String deviceId,
  ) async {
    _validate(input);

    final lang =
        CropEngine.supportedLanguages.contains(language) ? language : 'en';

    final apiKey = session.passwords['gnaniApiKey'];
    final gnani = (apiKey == null || apiKey.isEmpty) ? null : GnaniService(apiKey);
    if (gnani == null) {
      session.log('gnaniApiKey missing in passwords.yaml',
          level: LogLevel.warning);
    }

    // 1) ਬੋਲੀ → ਟੈਕਸਟ
    var transcript = '';
    if (gnani != null) {
      try {
        final bytes = audio.buffer
            .asUint8List(audio.offsetInBytes, audio.lengthInBytes);
        transcript = await gnani.transcribe(bytes, lang);
      } catch (e) {
        session.log('Gnani STT failed: $e', level: LogLevel.warning);
      }
    }

    // 2) ਫਸਲ ਦੀ ਸਲਾਹ (ਹਾਲੇ ਹਮੇਸ਼ਾ ਸਕਰੀਨ ਦੀਆਂ ਕੀਮਤਾਂ ਨਾਲ, ਟੈਕਸਟ ਸਿਰਫ਼ ਸੇਵ ਹੁੰਦਾ ਹੈ)
    final recs = CropEngine.recommend(input, language: lang);

    // 3) ਛੋਟਾ ਬੋਲਣ ਵਾਲਾ ਜਵਾਬ
    final replyText = _buildReply(recs, lang);

    // 4) ਟੈਕਸਟ → ਬੋਲੀ
    ByteData? audioOut;
    String? mime;
    if (gnani != null) {
      try {
        final g = await gnani.synthesize(replyText, lang);
        audioOut = ByteData.view(
            g.bytes.buffer, g.bytes.offsetInBytes, g.bytes.lengthInBytes);
        mime = g.mimeType;
      } catch (e) {
        session.log('Gnani TTS failed: $e', level: LogLevel.warning);
      }
    }

    // 5) ਡਾਟਾਬੇਸ ਵਿੱਚ ਸੇਵ
    final saved = await FarmerQuery.db.insertRow(
      session,
      FarmerQuery(
        deviceId: deviceId,
        createdAt: DateTime.now().toUtc(),
        language: lang,
        latitude: input.latitude,
        longitude: input.longitude,
        nitrogen: input.nitrogen,
        phosphorus: input.phosphorus,
        potassium: input.potassium,
        temperature: input.temperature,
        rainfall: input.rainfall,
        transcript: transcript.isEmpty ? null : transcript,
        topCrop: recs.first.cropKey,
        recommendations: recs,
      ),
    );

    return VoiceReply(
      transcript: transcript,
      replyText: replyText,
      audio: audioOut,
      audioMimeType: mime,
      query: saved,
    );
  }

  /// ਜਾਣ-ਬੁੱਝ ਕੇ ਅੰਕਾਂ ਤੋਂ ਬਿਨਾਂ ਸਾਦੇ ਸ਼ਬਦ: Gnani ਦੇ docs ਮੁਤਾਬਕ ਕੱਚੇ ਅੰਕ
  /// ਗਲਤ ਉਚਾਰੇ ਜਾ ਸਕਦੇ ਹਨ। ਪੂਰੇ ਕਾਰਨ ਸਕਰੀਨ 'ਤੇ ਦਿਖਦੇ ਹਨ।
  String _buildReply(List<CropRecommendation> recs, String lang) {
    String name(CropRecommendation c) => switch (lang) {
          'hi' => c.cropNameHi,
          'pa' => c.cropNamePa,
          _ => c.cropNameEn,
        };

    final top = name(recs[0]);
    final second = recs.length > 1 ? name(recs[1]) : null;
    final third = recs.length > 2 ? name(recs[2]) : null;

    switch (lang) {
      case 'pa':
        return 'ਤੁਹਾਡੇ ਖੇਤ ਲਈ ਸਭ ਤੋਂ ਵਧੀਆ ਫਸਲ $top ਹੈ।'
            '${second != null && third != null ? ' ਇਸ ਤੋਂ ਬਾਅਦ $second ਅਤੇ $third ਚੰਗੀਆਂ ਹਨ।' : ''}'
            ' ਪੂਰੇ ਕਾਰਨ ਸਕਰੀਨ ਤੇ ਵੇਖੋ।';
      case 'hi':
        return 'आपके खेत के लिए सबसे अच्छी फसल $top है।'
            '${second != null && third != null ? ' इसके बाद $second और $third अच्छी हैं।' : ''}'
            ' पूरे कारण स्क्रीन पर देखें।';
      default:
        return 'The best crop for your field is $top.'
            '${second != null && third != null ? ' After that, $second and $third are good options.' : ''}'
            ' See the full reasons on screen.';
    }
  }

  void _validate(SoilWeatherInput i) {
    void check(String name, double v, double min, double max) {
      if (v.isNaN || v < min || v > max) {
        throw ArgumentError('$name must be between $min and $max (got $v)');
      }
    }

    check('nitrogen', i.nitrogen, 0, 400);
    check('phosphorus', i.phosphorus, 0, 200);
    check('potassium', i.potassium, 0, 300);
    check('temperature', i.temperature, -5, 55);
    check('rainfall', i.rainfall, 0, 3000);
  }
}