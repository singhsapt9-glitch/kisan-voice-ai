import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:kisan_voice_ai_client/kisan_voice_ai_client.dart';

import '../core/device_id.dart';
import '../core/strings.dart';
import '../main.dart';
import '../services/audio_recorder_service.dart';
import '../services/location_service.dart';
import '../services/voice_repository.dart';
import 'history_screen.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _recorder = AudioRecorderService();

  // ਡਿਫ਼ਾਲਟ ਮੁੱਲ: ਕਣਕ/ਸਰ੍ਹੋਂ ਸਿਖਰ 'ਤੇ ਆਉਣੀ ਚਾਹੀਦੀ ਹੈ
  double _n = 100, _p = 50, _k = 40, _temp = 22, _rain = 500;
  Position? _pos;
  bool _locating = false;
  bool _loading = false;
  bool _recording = false;

  @override
  void initState() {
    super.initState();
    _fetchLocation();
  }

  @override
  void dispose() {
    _recorder.dispose();
    super.dispose();
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _fetchLocation() async {
    setState(() => _locating = true);
    final p = await LocationService.current();
    if (!mounted) return;
    setState(() {
      _pos = p;
      _locating = false;
    });
    if (p == null) _snack(tr('locationFail'));
  }

  SoilWeatherInput _buildInput() => SoilWeatherInput(
        nitrogen: _n,
        phosphorus: _p,
        potassium: _k,
        temperature: _temp,
        rainfall: _rain,
        latitude: _pos?.latitude,
        longitude: _pos?.longitude,
      );

  Future<void> _recommend({bool speak = false}) async {
    setState(() => _loading = true);
    try {
      final query = await client.crop.recommend(
        _buildInput(),
        await DeviceId.get(),
        appLang.value,
      );
      if (!mounted) return;
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(query: query, autoSpeak: speak),
        ),
      );
    } catch (e) {
      _snack('${tr('error')}: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggleMic() async {
    if (!_recording) {
      final ok = await _recorder.start();
      if (!ok) {
        _snack(tr('micDenied'));
        return;
      }
      setState(() => _recording = true);
      return;
    }

    setState(() => _recording = false);
    final path = await _recorder.stop();

    VoiceResult? result;
    if (path != null) {
      try {
        result = await VoiceRepository.ask(
          audioPath: path,
          language: appLang.value,
          input: _buildInput(),
          deviceId: await DeviceId.get(),
        );
      } catch (e) {
        _snack('${tr('error')}: $e');
      }
    }

    if (!mounted) return;

       if (result != null) {
      final r = result;
      final a = r.reply.audio;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            query: r.query,
            autoSpeak: true,
            replyText: r.reply.replyText,
            audio: a?.buffer.asUint8List(a.offsetInBytes, a.lengthInBytes),
            audioMime: r.reply.audioMimeType,
          ),
        ),
      );
    } 
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLang,
      builder: (context, lang, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text(tr('appTitle')),
            actions: [
              IconButton(
                tooltip: tr('history'),
                icon: const Icon(Icons.history),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HistoryScreen()),
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _languageToggle(lang),
              const SizedBox(height: 12),
              _locationChip(),
              const SizedBox(height: 16),
              Text(tr('fieldInputs'),
                  style: Theme.of(context).textTheme.titleMedium),
              _slider(tr('nitrogen'), _n, 0, 300, 'kg/ha',
                  (v) => setState(() => _n = v)),
              _slider(tr('phosphorus'), _p, 0, 150, 'kg/ha',
                  (v) => setState(() => _p = v)),
              _slider(tr('potassium'), _k, 0, 200, 'kg/ha',
                  (v) => setState(() => _k = v)),
              _slider(tr('temperature'), _temp, 0, 50, '°C',
                  (v) => setState(() => _temp = v)),
              _slider(tr('rainfall'), _rain, 0, 2000, 'mm',
                  (v) => setState(() => _rain = v)),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _loading ? null : () => _recommend(),
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.agriculture),
                label: Text(tr('recommend')),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
              ),
              const SizedBox(height: 24),
              _micButton(),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  Widget _languageToggle(String lang) {
    return SegmentedButton<String>(
      segments: const [
        ButtonSegment(value: 'pa', label: Text('ਪੰਜਾਬੀ')),
        ButtonSegment(value: 'hi', label: Text('हिन्दी')),
        ButtonSegment(value: 'en', label: Text('English')),
      ],
      selected: {lang},
      onSelectionChanged: (s) => appLang.value = s.first,
    );
  }

  Widget _locationChip() {
    final hasPos = _pos != null;
    final label = _locating
        ? tr('locating')
        : hasPos
            ? '${_pos!.latitude.toStringAsFixed(3)}, '
                '${_pos!.longitude.toStringAsFixed(3)}'
            : tr('getLocation');
    return Align(
      alignment: Alignment.centerLeft,
      child: ActionChip(
        avatar: Icon(hasPos ? Icons.location_on : Icons.my_location, size: 18),
        label: Text(label),
        onPressed: _locating ? null : _fetchLocation,
      ),
    );
  }

  Widget _slider(String label, double value, double min, double max,
      String unit, ValueChanged<double> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text('$label: ${value.round()} $unit'),
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: (max - min).round(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _micButton() {
    final color =
        _recording ? Colors.red : Theme.of(context).colorScheme.primary;
    return Column(
      children: [
        GestureDetector(
          onTap: _toggleMic,
          child: Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.4),
                  blurRadius: _recording ? 24 : 8,
                  spreadRadius: _recording ? 6 : 0,
                ),
              ],
            ),
            child: Icon(
              _recording ? Icons.stop : Icons.mic,
              color: Colors.white,
              size: 44,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(_recording ? tr('micRecording') : tr('micIdle')),
      ],
    );
  }
} 