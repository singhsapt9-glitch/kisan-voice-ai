import 'package:flutter/material.dart';
import 'package:kisan_voice_ai_client/kisan_voice_ai_client.dart';

import '../core/device_id.dart';
import '../core/strings.dart';
import '../main.dart';
import 'result_screen.dart';

/// ਇਸ ਫ਼ੋਨ ਦੀ ਪੁਰਾਣੀ ਸਲਾਹ, ਸਰਵਰ ਦੇ PostgreSQL ਡਾਟਾਬੇਸ ਤੋਂ।
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late Future<List<FarmerQuery>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<List<FarmerQuery>> _load() async =>
    client.crop.history(await DeviceId.get(), limit: 20);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr('history'))),
      body: FutureBuilder<List<FarmerQuery>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text('${tr('error')}\n${snap.error}'),
              ),
            );
          }

          final items = snap.data ?? [];
          if (items.isEmpty) {
            return Center(child: Text(tr('noHistory')));
          }

          return RefreshIndicator(
            onRefresh: () async {
              setState(() => _future = _load());
              await _future;
            },
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final q = items[i];
                final top =
                    q.recommendations.isNotEmpty ? q.recommendations.first : null;
                final when = q.createdAt.toLocal();

                return ListTile(
                  leading: const Icon(Icons.eco),
                  title: Text(
                    top != null
                        ? '${cropNameFor(top, q.language)} · ${top.score}%'
                        : q.topCrop,
                  ),
                  subtitle: Text(
                    '${when.day}/${when.month}/${when.year} '
                    '${when.hour.toString().padLeft(2, '0')}:'
                    '${when.minute.toString().padLeft(2, '0')}'
                    '  ·  N${q.nitrogen.round()} P${q.phosphorus.round()} '
                    'K${q.potassium.round()}',
                  ),
                  trailing: Text(q.language.toUpperCase()),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ResultScreen(query: q),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}