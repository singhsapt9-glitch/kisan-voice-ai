import 'package:flutter/material.dart';
import 'package:kisan_voice_ai_client/kisan_voice_ai_client.dart';

import '../core/strings.dart';
import '../main.dart';

/// "ML ਦੀ ਦੂਜੀ ਰਾਇ": Random Forest ਮਾਡਲ ਦੀਆਂ ਸਿਖਰਲੀਆਂ 3 ਫਸਲਾਂ।
/// ਸਰਵਰ ਖਾਲੀ ਸੂਚੀ ਮੋੜੇ ਜਾਂ ਗਲਤੀ ਆਵੇ ਤਾਂ ਇਹ ਕਾਰਡ ਚੁੱਪ-ਚਾਪ ਲੁਕ ਜਾਂਦਾ ਹੈ,
/// ਤਾਂ ਜੋ ਬਾਕੀ ਸਲਾਹ ਕਦੇ ਖ਼ਰਾਬ ਨਾ ਹੋਵੇ।
class MlOpinionCard extends StatefulWidget {
  final FarmerQuery query;

  const MlOpinionCard({super.key, required this.query});

  @override
  State<MlOpinionCard> createState() => _MlOpinionCardState();
}

class _MlOpinionCardState extends State<MlOpinionCard> {
  late Future<List<MlPrediction>> _future;

  String get _lang => widget.query.language;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<List<MlPrediction>> _load() {
    final q = widget.query;
    return client.ml.predict(
      SoilWeatherInput(
        nitrogen: q.nitrogen,
        phosphorus: q.phosphorus,
        potassium: q.potassium,
        temperature: q.temperature,
        rainfall: q.rainfall,
        latitude: q.latitude,
        longitude: q.longitude,
      ),
    );
  }

  String _name(MlPrediction p) => switch (_lang) {
        'hi' => p.cropNameHi,
        'pa' => p.cropNamePa,
        _ => p.cropNameEn,
      };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return FutureBuilder<List<MlPrediction>>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        }

        final items = snap.data ?? const <MlPrediction>[];
        if (snap.hasError || items.isEmpty) return const SizedBox.shrink();

        return Card(
          margin: const EdgeInsets.only(top: 8, bottom: 12),
          color: scheme.surfaceContainerHighest,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.psychology, color: scheme.primary),
                    const SizedBox(width: 8),
                    Text(
                      tr('mlTitle', _lang),
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                for (final p in items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _name(p),
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Expanded(
                              child: LinearProgressIndicator(
                                value: p.confidence / 100,
                                minHeight: 8,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text('${tr('mlConfidence', _lang)} ${p.confidence}%'),
                          ],
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 4),
                Text(
                  tr('mlNote', _lang),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}