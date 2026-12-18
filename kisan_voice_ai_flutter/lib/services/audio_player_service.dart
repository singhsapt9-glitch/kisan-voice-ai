import 'dart:typed_data';
import 'package:audioplayers/audioplayers.dart';

/// ਸਰਵਰ ਤੋਂ ਆਈ Gnani ਦੀ ਆਡੀਓ (MP3) ਵਜਾਉਂਦੀ ਹੈ।
class AudioPlayerService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> playBytes(Uint8List bytes, {String? mime}) async {
    await _player.stop();
    await _player.play(BytesSource(bytes, mimeType: mime ?? 'audio/mpeg'));
  }

  Future<void> stop() => _player.stop();
  Future<void> dispose() => _player.dispose();
}