import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

/// Gnani ਵੱਲੋਂ ਗਲਤੀ ਆਵੇ ਤਾਂ ਇਹ ਸੁੱਟੀ ਜਾਂਦੀ ਹੈ।
/// voice_endpoint ਇਸਨੂੰ ਫੜ ਕੇ ਟੈਕਸਟ ਵਾਲੇ fallback 'ਤੇ ਚਲਾ ਜਾਂਦਾ ਹੈ।
class GnaniException implements Exception {
  final String message;
  GnaniException(this.message);

  @override
  String toString() => 'GnaniException: $message';
}

class GnaniAudio {
  final Uint8List bytes;
  final String mimeType;
  GnaniAudio(this.bytes, this.mimeType);
}

/// Gnani Vachana API: ਬੋਲੀ → ਟੈਕਸਟ (Prisma) ਅਤੇ ਟੈਕਸਟ → ਬੋਲੀ (Timbre)।
/// ਐਂਡਪੁਆਇੰਟ ਅਤੇ ਹੈਡਰ docs.gnani.ai ਤੋਂ ਲਏ ਗਏ ਹਨ।
class GnaniService {
  final String apiKey;
  GnaniService(this.apiKey);

  static const _sttUrl = 'https://api.vachana.ai/stt/v3';
  static const _ttsUrl = 'https://api.vachana.ai/api/v1/tts/inference';

  // Timbre v3.0 ਦੀ ਹਰ ਆਵਾਜ਼ ਸਾਰੀਆਂ ਭਾਸ਼ਾਵਾਂ ਬੋਲਦੀ ਹੈ।
  // ਨਾਮ ਨਾ ਚੱਲੇ ਤਾਂ docs ਦੀ Available Voices ਸੂਚੀ ਵਿੱਚੋਂ ਕੋਈ ਹੋਰ ਚੁਣੋ।
  static const _voice = 'Shivani';

  static const _langCodes = {
    'pa': 'pa-IN',
    'hi': 'hi-IN',
    'en': 'en-IN',
  };

  /// ਕਿਸਾਨ ਦੀ ਆਵਾਜ਼ (ਵੱਧ ਤੋਂ ਵੱਧ 30 ਸਕਿੰਟ) ਨੂੰ ਟੈਕਸਟ ਬਣਾਉਂਦੀ ਹੈ।
  /// ਖਾਲੀ ਟੈਕਸਟ ਗਲਤੀ ਨਹੀਂ ਹੈ, ਇਸਦਾ ਮਤਲਬ ਹੈ ਕੋਈ ਬੋਲੀ ਨਹੀਂ ਸੁਣੀ।
  Future<String> transcribe(
    Uint8List audio,
    String lang, {
    String filename = 'question.wav',
  }) async {
    final req = http.MultipartRequest('POST', Uri.parse(_sttUrl))
      ..headers['X-API-Key-ID'] = apiKey
      ..fields['model'] = 'prisma-v3.0'
      ..fields['language_code'] = _langCodes[lang] ?? 'indic-auto'
      ..files.add(
        http.MultipartFile.fromBytes('audio_file', audio, filename: filename),
      );

    try {
      final streamed = await req.send().timeout(const Duration(seconds: 20));
      final res = await http.Response.fromStream(streamed);

      if (res.statusCode != 200) {
        throw GnaniException('STT HTTP ${res.statusCode}: ${_short(res)}');
      }

      final body = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
      if (body['success'] == false) {
        throw GnaniException('STT error: ${body['error']}');
      }
      return ((body['transcript'] as String?) ?? '').trim();
    } on GnaniException {
      rethrow;
    } catch (e) {
      throw GnaniException('STT failed: $e');
    }
  }

  /// ਟੈਕਸਟ ਨੂੰ MP3 ਆਡੀਓ ਵਿੱਚ ਬਦਲਦੀ ਹੈ।
  Future<GnaniAudio> synthesize(String text, String lang) async {
    try {
      final res = await http
          .post(
            Uri.parse(_ttsUrl),
            headers: {
              'Content-Type': 'application/json',
              'X-API-Key-ID': apiKey,
            },
            body: jsonEncode({
              'text': text,
              'voice': _voice,
              'model': 'timbre-v3.0',
              'language': _langCodes[lang] ?? 'auto',
              'speed': 1.0,
              'audio_config': {
                'container': 'mp3',
                'sample_rate': 24000,
                'bitrate': '64k',
              },
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (res.statusCode != 200) {
        throw GnaniException('TTS HTTP ${res.statusCode}: ${_short(res)}');
      }
      return GnaniAudio(res.bodyBytes, 'audio/mpeg');
    } on GnaniException {
      rethrow;
    } catch (e) {
      throw GnaniException('TTS failed: $e');
    }
  }

  static String _short(http.Response r) {
    final s = utf8.decode(r.bodyBytes, allowMalformed: true);
    return s.length > 300 ? '${s.substring(0, 300)}…' : s;
  }
}