import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:kisan_voice_ai_client/kisan_voice_ai_client.dart';

import '../core/strings.dart';
import '../main.dart';
import '../services/audio_player_service.dart';
import '../services/speech_service.dart';
import 'result_screen.dart' show cropNameFor;

/// ਪ੍ਰਤੀ ਏਕੜ ਖਾਦ ਦਾ ਹਿਸਾਬ।
/// ਮਿੱਟੀ ਦੇ ਮੁੱਲ ਅਤੇ ਭਾਸ਼ਾ ਪਿਛਲੀ ਸਲਾਹ (FarmerQuery) ਤੋਂ ਲੈਂਦੀ ਹੈ,
/// ਇਸ ਲਈ ਹਿਸਟਰੀ ਵਿੱਚੋਂ ਖੋਲ੍ਹੀ ਸਲਾਹ ਲਈ ਵੀ ਚੱਲੇਗੀ।
class FertilizerScreen extends StatefulWidget {
  final FarmerQuery query;

  const FertilizerScreen({super.key, required this.query});

  @override
  State<FertilizerScreen> createState() => _FertilizerScreenState();
}

class _FertilizerScreenState extends State<FertilizerScreen> {
  final _speech = SpeechService();
  final _player = AudioPlayerService();

  late String _cropKey;
  double _acres = 1;

  FertilizerPlan? _plan;
  bool _loading = false;
  bool _stale = false; // ਏਕੜ/ਫਸਲ ਬਦਲੀ ਪਰ ਹਿਸਾਬ ਨਹੀਂ ਲਾਇਆ
  String? _error;

  String get _lang => widget.query.language;

  // ਖਾਦ ਦੀ ਇੱਕ ਬੋਰੀ ਦਾ ਆਮ ਭਾਰ (ਕਿੱਲੋ): ਯੂਰੀਆ 45, ਡੀ.ਏ.ਪੀ. 50, ਪੋਟਾਸ਼ 50
  static const _ureaBag = 45.0, _dapBag = 50.0, _potashBag = 50.0;

  @override
  void initState() {
    super.initState();
    final recs = widget.query.recommendations;
    _cropKey = recs.isNotEmpty ? recs.first.cropKey : widget.query.topCrop;
    _calculate();
  }

  @override
  void dispose() {
    _speech.stop();
    _player.dispose();
    super.dispose();
  }

  Future<void> _calculate() async {
    final q = widget.query;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final plan = await client.fertilizer.plan(
        SoilWeatherInput(
          nitrogen: q.nitrogen,
          phosphorus: q.phosphorus,
          potassium: q.potassium,
          temperature: q.temperature,
          rainfall: q.rainfall,
          latitude: q.latitude,
          longitude: q.longitude,
        ),
        _cropKey,
        _acres,
        _lang,
      );
      if (!mounted) return;
      setState(() {
        _plan = plan;
        _stale = false;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  Future<void> _speak() async {
    final plan = _plan;
    if (plan == null) return;

    final a = plan.audio;
    if (a != null) {
      try {
        final bytes = a.buffer.asUint8List(a.offsetInBytes, a.lengthInBytes);
        await _player.playBytes(bytes, mime: plan.audioMimeType);
        return;
      } catch (_) {
        // ਨਾ ਚੱਲੇ ਤਾਂ ਹੇਠਾਂ ਫ਼ੋਨ ਦੀ ਆਵਾਜ਼ 'ਤੇ ਚਲੇ ਜਾਓ
      }
    }
    await _speech.speak(plan.replyText, _lang);
  }

  void _setAcres(double v) {
    setState(() {
      _acres = v.clamp(0.5, 50).toDouble();
      _stale = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final recs = widget.query.recommendations;
    final plan = _plan;

    return Scaffold(
      appBar: AppBar(title: Text(tr('fertTitle', _lang))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ਫਸਲ ਚੁਣੋ
          Text(tr('fertCrop', _lang),
              style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 4),
          DropdownButton<String>(
            isExpanded: true,
            value: recs.any((r) => r.cropKey == _cropKey) ? _cropKey : null,
            items: [
              for (final r in recs)
                DropdownMenuItem(
                  value: r.cropKey,
                  child: Text(cropNameFor(r, _lang)),
                ),
            ],
            onChanged: (v) {
              if (v == null) return;
              setState(() {
                _cropKey = v;
                _stale = true;
              });
            },
          ),
          const SizedBox(height: 12),

          // ਏਕੜ
          Text(tr('acres', _lang),
              style: Theme.of(context).textTheme.titleSmall),
          Row(
            children: [
              IconButton.filledTonal(
                onPressed: () => _setAcres(_acres - 0.5),
                icon: const Icon(Icons.remove),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    _acres == _acres.roundToDouble()
                        ? '${_acres.toInt()}'
                        : _acres.toStringAsFixed(1),
                    style: const TextStyle(
                        fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              IconButton.filledTonal(
                onPressed: () => _setAcres(_acres + 0.5),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 8),

          FilledButton.icon(
            onPressed: _loading ? null : _calculate,
            icon: _loading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.calculate),
            label: Text(tr('calculate', _lang)),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
          ),

          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text('${tr('error', _lang)}\n$_error'),
            ),

          if (plan != null) ...[
            const SizedBox(height: 16),
            if (_stale)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  '↻ ${tr('calculate', _lang)}',
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            _FertCard(
              icon: Icons.grass,
              label: tr('urea', _lang),
              perAcre: plan.ureaKgPerAcre,
              total: plan.ureaKgTotal,
              bagKg: _ureaBag,
              lang: _lang,
            ),
            _FertCard(
              icon: Icons.science,
              label: tr('dap', _lang),
              perAcre: plan.dapKgPerAcre,
              total: plan.dapKgTotal,
              bagKg: _dapBag,
              lang: _lang,
            ),
            _FertCard(
              icon: Icons.spa,
              label: tr('potash', _lang),
              perAcre: plan.potashKgPerAcre,
              total: plan.potashKgTotal,
              bagKg: _potashBag,
              lang: _lang,
            ),
            const SizedBox(height: 8),
            for (final n in plan.notes)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• '),
                    Expanded(child: Text(n)),
                  ],
                ),
              ),
            const SizedBox(height: 72),
          ],
        ],
      ),
      floatingActionButton: plan == null
          ? null
          : FloatingActionButton.extended(
              onPressed: _speak,
              icon: const Icon(Icons.volume_up),
              label: Text(tr('listen', _lang)),
            ),
    );
  }
}

class _FertCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final double perAcre;
  final double total;
  final double bagKg;
  final String lang;

  const _FertCard({
    required this.icon,
    required this.label,
    required this.perAcre,
    required this.total,
    required this.bagKg,
    required this.lang,
  });

  @override
  Widget build(BuildContext context) {
    final bags = total / bagKg;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, size: 36, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('${perAcre.round()} ${tr('kg', lang)} ${tr('perAcre', lang)}'),
                  Text('${tr('total', lang)}: ${total.toStringAsFixed(1)} ${tr('kg', lang)}'
                      '  (≈ ${bags.toStringAsFixed(1)} ${tr('bags', lang)})'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}