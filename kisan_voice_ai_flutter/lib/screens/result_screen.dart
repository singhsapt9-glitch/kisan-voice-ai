import 'package:flutter/material.dart';
import 'package:kisan_voice_ai_client/kisan_voice_ai_client.dart';

import '../core/strings.dart';
import '../services/speech_service.dart';
import 'dart:typed_data';
import '../services/audio_player_service.dart';
import 'fertilizer_screen.dart';
import '../widgets/ml_opinion_card.dart';
/// ਚੁਣੀ ਹੋਈ ਭਾਸ਼ਾ ਵਿੱਚ ਫਸਲ ਦਾ ਨਾਮ ਦਿੰਦੀ ਹੈ।
/// history_screen.dart ਵੀ ਇਹੀ ਫੰਕਸ਼ਨ ਵਰਤਦੀ ਹੈ।
String cropNameFor(CropRecommendation c, String lang) => switch (lang) {
      'hi' => c.cropNameHi,
      'pa' => c.cropNamePa,
      _ => c.cropNameEn,
    };

class ResultScreen extends StatefulWidget {
  final FarmerQuery query;

  /// true ਹੋਵੇ ਤਾਂ ਸਕਰੀਨ ਖੁੱਲ੍ਹਦੇ ਹੀ ਸਲਾਹ ਬੋਲ ਕੇ ਸੁਣਾਉਂਦੀ ਹੈ।
  final bool autoSpeak;

  /// ਆਵਾਜ਼ ਵਾਲੇ ਸਵਾਲ ਤੋਂ ਆਇਆ ਬੋਲਣ ਵਾਲਾ ਟੈਕਸਟ ਅਤੇ Gnani ਦੀ ਆਡੀਓ (ਦੋਵੇਂ ਵਿਕਲਪਿਕ)।
  final String? replyText;
  final Uint8List? audio;
  final String? audioMime;

  const ResultScreen({
    super.key,
    required this.query,
    this.autoSpeak = false,
    this.replyText,
    this.audio,
    this.audioMime,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final _speech = SpeechService();
  final _player = AudioPlayerService();

  String get _lang => widget.query.language;

  @override
  void initState() {
    super.initState();
    if (widget.autoSpeak) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _speak());
    }
  }

  @override
  void dispose() {
    _speech.stop();
    _player.dispose();
    super.dispose();
  }

  Future<void> _speak() async {
    // 1) Gnani ਦੀ ਆਡੀਓ ਹੋਵੇ ਤਾਂ ਉਹ ਵਜਾਓ
    if (widget.audio != null) {
      try {
        await _player.playBytes(widget.audio!, mime: widget.audioMime);
        return;
      } catch (_) {
        // ਨਾ ਚੱਲੇ ਤਾਂ ਹੇਠਾਂ ਫ਼ੋਨ ਦੀ ਆਵਾਜ਼ 'ਤੇ ਚਲੇ ਜਾਓ
      }
    }

    // 2) fallback: ਫ਼ੋਨ/ਬ੍ਰਾਊਜ਼ਰ ਦੀ ਆਪਣੀ ਆਵਾਜ਼
    final recs = widget.query.recommendations;
    if (recs.isEmpty) return;

    final text = widget.replyText ??
        '${tr('bestCrop', _lang)} ${cropNameFor(recs.first, _lang)}. '
            '${recs.first.reasons.join(' ')}';
    await _speech.speak(text, _lang);
  }

  @override
  Widget build(BuildContext context) {
    final recs = widget.query.recommendations;

    return Scaffold(
      appBar: AppBar(
        title: Text(tr('topCrops', _lang)),
        actions: [
          IconButton(
            tooltip: tr('listen', _lang),
            icon: const Icon(Icons.volume_up),
            onPressed: _speak,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 160),
        children: [
          for (var i = 0; i < recs.length; i++)
            _CropCard(
              rank: i + 1,
              rec: recs[i],
              lang: _lang,
              initiallyExpanded: i == 0,
            ),
          if (recs.isNotEmpty) MlOpinionCard(query: widget.query),
        ],
      ),
            floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton.extended(
            heroTag: 'fert',
            onPressed: recs.isEmpty
                ? null
                : () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            FertilizerScreen(query: widget.query),
                      ),
                    ),
            icon: const Icon(Icons.grass),
            label: Text(tr('fertButton', _lang)),
          ),
          const SizedBox(height: 12),
          FloatingActionButton.extended(
            heroTag: 'listen',
            onPressed: _speak,
            icon: const Icon(Icons.volume_up),
            label: Text(tr('listen', _lang)),
          ),
        ],
      ),
    );
  }
}

class _CropCard extends StatelessWidget {
  final int rank;
  final CropRecommendation rec;
  final String lang;
  final bool initiallyExpanded;

  const _CropCard({
    required this.rank,
    required this.rec,
    required this.lang,
    required this.initiallyExpanded,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        leading: CircleAvatar(
          backgroundColor:
              rank == 1 ? scheme.primary : scheme.secondaryContainer,
          foregroundColor:
              rank == 1 ? scheme.onPrimary : scheme.onSecondaryContainer,
          child: Text('$rank'),
        ),
        title: Text(
          cropNameFor(rec, lang),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: rec.score / 100,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 10),
              Text('${tr('fit', lang)} ${rec.score}%'),
            ],
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final r in rec.reasons)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('• '),
                  Expanded(child: Text(r)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}