import 'dart:math';

import '../generated/protocol.dart';
import 'crop_profiles.dart';

enum _Status { ok, low, high }

class _Text {
  final Map<Factor, String> factor;
  final String Function(String f, String v, String u, String crop, String lo, String hi) ok;
  final String Function(String f, String v, String u, String crop, String lo, String hi) low;
  final String Function(String f, String v, String u, String crop, String lo, String hi) high;
  final Map<Factor, String> lowAdvice;
  final Map<Factor, String> highAdvice;

  _Text({
    required this.factor,
    required this.ok,
    required this.low,
    required this.high,
    required this.lowAdvice,
    required this.highAdvice,
  });
}

class CropEngine {
  static const supportedLanguages = ['en', 'hi', 'pa'];

  static const Map<Factor, String> _units = {
    Factor.nitrogen: 'kg/ha',
    Factor.phosphorus: 'kg/ha',
    Factor.potassium: 'kg/ha',
    Factor.temperature: '°C',
    Factor.rainfall: 'mm',
  };

  static final Map<String, _Text> _text = {
    'en': _Text(
      factor: {
        Factor.nitrogen: 'Nitrogen',
        Factor.phosphorus: 'Phosphorus',
        Factor.potassium: 'Potassium',
        Factor.temperature: 'Temperature',
        Factor.rainfall: 'Rainfall',
      },
      ok: (f, v, u, c, lo, hi) => '$f $v$u suits $c (ideal $lo-$hi$u).',
      low: (f, v, u, c, lo, hi) => '$f $v$u is low for $c (ideal $lo-$hi$u).',
      high: (f, v, u, c, lo, hi) => '$f $v$u is high for $c (ideal $lo-$hi$u).',
      lowAdvice: {
        Factor.nitrogen: 'Add urea.',
        Factor.phosphorus: 'Add DAP.',
        Factor.potassium: 'Add muriate of potash.',
        Factor.temperature: 'Adjust the sowing date.',
        Factor.rainfall: 'Plan extra irrigation.',
      },
      highAdvice: {
        Factor.nitrogen: 'Reduce nitrogen fertilizer.',
        Factor.phosphorus: 'Reduce phosphorus fertilizer.',
        Factor.potassium: 'Reduce potash fertilizer.',
        Factor.temperature: 'Adjust the sowing date.',
        Factor.rainfall: 'Ensure good drainage.',
      },
    ),
    'hi': _Text(
      factor: {
        Factor.nitrogen: 'नाइट्रोजन',
        Factor.phosphorus: 'फॉस्फोरस',
        Factor.potassium: 'पोटाश',
        Factor.temperature: 'तापमान',
        Factor.rainfall: 'बारिश',
      },
      ok: (f, v, u, c, lo, hi) => '$f $v$u $c के लिए सही है (उचित $lo-$hi$u)।',
      low: (f, v, u, c, lo, hi) => '$f $v$u $c के लिए कम है (उचित $lo-$hi$u)।',
      high: (f, v, u, c, lo, hi) => '$f $v$u $c के लिए ज़्यादा है (उचित $lo-$hi$u)।',
      lowAdvice: {
        Factor.nitrogen: 'यूरिया डालें।',
        Factor.phosphorus: 'डीएपी डालें।',
        Factor.potassium: 'म्यूरेट ऑफ पोटाश डालें।',
        Factor.temperature: 'बुवाई का समय बदलें।',
        Factor.rainfall: 'अतिरिक्त सिंचाई की योजना बनाएं।',
      },
      highAdvice: {
        Factor.nitrogen: 'नाइट्रोजन खाद कम डालें।',
        Factor.phosphorus: 'फॉस्फोरस खाद कम डालें।',
        Factor.potassium: 'पोटाश खाद कम डालें।',
        Factor.temperature: 'बुवाई का समय बदलें।',
        Factor.rainfall: 'पानी की निकासी का ध्यान रखें।',
      },
    ),
    'pa': _Text(
      factor: {
        Factor.nitrogen: 'ਨਾਈਟ੍ਰੋਜਨ',
        Factor.phosphorus: 'ਫਾਸਫੋਰਸ',
        Factor.potassium: 'ਪੋਟਾਸ਼',
        Factor.temperature: 'ਤਾਪਮਾਨ',
        Factor.rainfall: 'ਮੀਂਹ',
      },
      ok: (f, v, u, c, lo, hi) => '$f $v$u $c ਲਈ ਠੀਕ ਹੈ (ਠੀਕ ਮਾਤਰਾ $lo-$hi$u)।',
      low: (f, v, u, c, lo, hi) => '$f $v$u $c ਲਈ ਘੱਟ ਹੈ (ਠੀਕ ਮਾਤਰਾ $lo-$hi$u)।',
      high: (f, v, u, c, lo, hi) => '$f $v$u $c ਲਈ ਵੱਧ ਹੈ (ਠੀਕ ਮਾਤਰਾ $lo-$hi$u)।',
      lowAdvice: {
        Factor.nitrogen: 'ਯੂਰੀਆ ਪਾਓ।',
        Factor.phosphorus: 'ਡੀਏਪੀ ਪਾਓ।',
        Factor.potassium: 'ਮਿਊਰੇਟ ਆਫ਼ ਪੋਟਾਸ਼ ਪਾਓ।',
        Factor.temperature: 'ਬਿਜਾਈ ਦਾ ਸਮਾਂ ਬਦਲੋ।',
        Factor.rainfall: 'ਵਾਧੂ ਸਿੰਚਾਈ ਦੀ ਯੋਜਨਾ ਬਣਾਓ।',
      },
      highAdvice: {
        Factor.nitrogen: 'ਨਾਈਟ੍ਰੋਜਨ ਖਾਦ ਘੱਟ ਪਾਓ।',
        Factor.phosphorus: 'ਫਾਸਫੋਰਸ ਖਾਦ ਘੱਟ ਪਾਓ।',
        Factor.potassium: 'ਪੋਟਾਸ਼ ਖਾਦ ਘੱਟ ਪਾਓ।',
        Factor.temperature: 'ਬਿਜਾਈ ਦਾ ਸਮਾਂ ਬਦਲੋ।',
        Factor.rainfall: 'ਪਾਣੀ ਦੇ ਨਿਕਾਸ ਦਾ ਧਿਆਨ ਰੱਖੋ।',
      },
    ),
  };

  /// Returns the top [topN] crops, best first. Reasons are in [language].
  static List<CropRecommendation> recommend(
    SoilWeatherInput input, {
    String language = 'en',
    int topN = 3,
  }) {
    final lang = supportedLanguages.contains(language) ? language : 'en';

    final values = <Factor, double>{
      Factor.nitrogen: input.nitrogen,
      Factor.phosphorus: input.phosphorus,
      Factor.potassium: input.potassium,
      Factor.temperature: input.temperature,
      Factor.rainfall: input.rainfall,
    };

    final results = <CropRecommendation>[];

    for (final crop in cropProfiles) {
      double total = 0;
      final reasons = <String>[];

      for (final factor in Factor.values) {
        final range = crop.ranges[factor]!;
        final value = values[factor]!;
        total += factorWeights[factor]! * _factorScore(value, range);
        reasons.add(_reason(crop, factor, value, range, lang));
      }

      results.add(CropRecommendation(
        cropKey: crop.key,
        cropNameEn: crop.nameEn,
        cropNameHi: crop.nameHi,
        cropNamePa: crop.namePa,
        score: (total * 100).round().clamp(0, 100),
        reasons: reasons,
      ));
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    return results.take(topN).toList();
  }

  /// 1.0 inside the ideal range, falling linearly to 0 once the value is
  /// one full range-width outside it.
  static double _factorScore(double v, Range r) {
    if (v >= r.min && v <= r.max) return 1.0;
    final distance = v < r.min ? r.min - v : v - r.max;
    return max(0.0, 1.0 - distance / r.width);
  }

  static _Status _status(double v, Range r) {
    if (v < r.min) return _Status.low;
    if (v > r.max) return _Status.high;
    return _Status.ok;
  }

  static String _reason(
    CropProfile crop,
    Factor factor,
    double value,
    Range range,
    String lang,
  ) {
    final t = _text[lang]!;
    final cropName = switch (lang) {
      'hi' => crop.nameHi,
      'pa' => crop.namePa,
      _ => crop.nameEn,
    };
    final f = t.factor[factor]!;
    final v = _fmt(value);
    final u = _units[factor]!;
    final lo = _fmt(range.min);
    final hi = _fmt(range.max);

    switch (_status(value, range)) {
      case _Status.ok:
        return t.ok(f, v, u, cropName, lo, hi);
      case _Status.low:
        return '${t.low(f, v, u, cropName, lo, hi)} ${t.lowAdvice[factor]!}';
      case _Status.high:
        return '${t.high(f, v, u, cropName, lo, hi)} ${t.highAdvice[factor]!}';
    }
  }

  static String _fmt(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);
}