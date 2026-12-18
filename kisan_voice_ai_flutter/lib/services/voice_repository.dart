import 'dart:typed_data';

import 'dart:io' show File;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:kisan_voice_ai_client/kisan_voice_ai_client.dart';

import '../main.dart';

/// ਆਵਾਜ਼ ਵਾਲੇ ਸਵਾਲ ਦਾ ਨਤੀਜਾ।
class VoiceResult {
  final String transcript;
  final FarmerQuery query;

  /// ਸਰਵਰ ਦਾ ਪੂਰਾ ਜਵਾਬ: ਬੋਲਣ ਵਾਲਾ ਟੈਕਸਟ ਅਤੇ Gnani ਦੀ ਆਡੀਓ (ਹੋ ਸਕਦਾ ਹੈ null)।
  final VoiceReply reply;

  VoiceResult({
    required this.transcript,
    required this.query,
    required this.reply,
  });
}

/// ਰਿਕਾਰਡ ਕੀਤੀ ਆਡੀਓ ਸਰਵਰ ਦੇ voice endpoint ਨੂੰ ਭੇਜਦੀ ਹੈ।
/// ਸਰਵਰ Gnani STT ਚਲਾਉਂਦਾ ਹੈ, ਫਸਲ ਦੀ ਸਲਾਹ ਕੱਢਦਾ ਹੈ, Gnani TTS ਨਾਲ ਆਡੀਓ ਬਣਾਉਂਦਾ ਹੈ
/// ਅਤੇ ਡਾਟਾਬੇਸ ਵਿੱਚ ਸੇਵ ਕਰਦਾ ਹੈ।
///
/// ਗਲਤੀ ਆਵੇ ਤਾਂ ਇਹ null ਮੋੜਦੀ ਹੈ ਅਤੇ ਹੋਮ ਸਕਰੀਨ ਸਕਰੀਨ ਦੀਆਂ ਕੀਮਤਾਂ ਨਾਲ
/// ਸਲਾਹ ਕੱਢ ਕੇ ਫ਼ੋਨ ਦੀ ਆਵਾਜ਼ ਵਿੱਚ ਸੁਣਾ ਦਿੰਦੀ ਹੈ।
class VoiceRepository {
  static Future<VoiceResult?> ask({
    required String audioPath,
    required String language,
    required SoilWeatherInput input,
    required String deviceId,
  }) async {
    // Android: ਫਾਈਲ ਦਾ ਰਸਤਾ, Chrome: blob URL। XFile ਦੋਵੇਂ ਪੜ੍ਹ ਲੈਂਦਾ ਹੈ।
    final Uint8List bytes = kIsWeb
    ? await http.readBytes(Uri.parse(audioPath))
    : await File(audioPath).readAsBytes();

    // ਬਹੁਤ ਛੋਟੀ ਰਿਕਾਰਡਿੰਗ (ਸ਼ਾਇਦ ਗਲਤੀ ਨਾਲ ਦਬ ਗਿਆ) ਸਰਵਰ ਨੂੰ ਨਾ ਭੇਜੋ।
    // 16 kHz, 16-bit mono WAV ਦੇ 0.3 ਸਕਿੰਟ ਲਗਭਗ 10 KB ਹੁੰਦੇ ਹਨ।
    if (bytes.lengthInBytes < 10000) return null;

    final reply = await client.voice.askByVoice(
      ByteData.view(bytes.buffer, bytes.offsetInBytes, bytes.lengthInBytes),
      language,
      input,
      deviceId,
    );

    return VoiceResult(
      transcript: reply.transcript,
      query: reply.query,
      reply: reply,
    );
  }
}