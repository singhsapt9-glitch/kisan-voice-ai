import 'dart:math';

import '../generated/protocol.dart';
import 'crop_profiles.dart';
import 'fertilizer_profiles.dart';

enum _Level { low, ok, high }

/// ਮਿੱਟੀ ਦੇ ਮੁੱਲ ਮੁਤਾਬਕ ਖਾਦ ਦੀ ਮਾਤਰਾ ਦਾ ਹਿਸਾਬ।
///
/// ਤਰੀਕਾ:
/// 1) ਫਸਲ ਦੀ ਪ੍ਰਤੀ ਏਕੜ ਲੋੜ (N, P2O5, K2O) fertilizer_profiles.dart ਤੋਂ।
/// 2) ਮਿੱਟੀ ਵਿੱਚ N/P/K ਘੱਟ ਹੋਵੇ ਤਾਂ ਪੂਰੀ ਲੋੜ, ਠੀਕ ਹੋਵੇ ਤਾਂ 3/4, ਵੱਧ ਹੋਵੇ ਤਾਂ 1/4।
/// 3) ਖਾਦ ਵਿੱਚ ਬਦਲਣਾ: ਯੂਰੀਆ 46% N, ਡੀ.ਏ.ਪੀ. 18% N + 46% P2O5, ਪੋਟਾਸ਼ (MOP) 60% K2O।
/// 4) ਡੀ.ਏ.ਪੀ. ਵਿੱਚੋਂ ਮਿਲਦੀ ਨਾਈਟ੍ਰੋਜਨ ਯੂਰੀਆ ਵਿੱਚੋਂ ਘਟਾਈ ਜਾਂਦੀ ਹੈ, ਤਾਂ ਜੋ ਦੋਹਰੀ ਨਾ ਪਵੇ।
class FertilizerEngine {
  static const supportedLanguages = ['en', 'hi', 'pa'];

  // ਖਾਦਾਂ ਵਿੱਚ ਪੌਸ਼ਟਿਕ ਤੱਤ ਦਾ ਹਿੱਸਾ
  static const double _ureaN = 0.46;
  static const double _dapN = 0.18;
  static const double _dapP = 0.46;
  static const double _mopK = 0.60;

  // ਮਿੱਟੀ ਦੀ ਹਾਲਤ ਮੁਤਾਬਕ ਲੋੜ ਦਾ ਕਿੰਨਾ ਹਿੱਸਾ ਪਾਉਣਾ ਹੈ
  static const Map<_Level, double> _factor = {
    _Level.low: 1.0,
    _Level.ok: 0.75,
    _Level.high: 0.25,
  };

  static FertilizerPlan plan({
    required SoilWeatherInput input,
    required String cropKey,
    required double acres,
    String language = 'en',
  }) {
    final lang = supportedLanguages.contains(language) ? language : 'en';

    final crop = cropProfiles.where((c) => c.key == cropKey).firstOrNull;
    if (crop == null) {
      throw ArgumentError('Unknown crop: $cropKey');
    }

    final need = fertilizerNeeds[cropKey] ?? defaultFertilizerNeed;

    final levelN = _level(input.nitrogen, crop.ranges[Factor.nitrogen]!);
    final levelP = _level(input.phosphorus, crop.ranges[Factor.phosphorus]!);
    final levelK = _level(input.potassium, crop.ranges[Factor.potassium]!);

    final nNeed = need.n * _factor[levelN]!;
    final pNeed = need.p2o5 * _factor[levelP]!;
    final kNeed = need.k2o * _factor[levelK]!;

    final dap = pNeed / _dapP;
    final nFromDap = dap * _dapN;
    final urea = max(0.0, nNeed - nFromDap) / _ureaN;
    final potash = kNeed / _mopK;

    final cropName = switch (lang) {
      'hi' => crop.nameHi,
      'pa' => crop.namePa,
      _ => crop.nameEn,
    };

    final u = urea.round();
    final d = dap.round();
    final p = potash.round();

    return FertilizerPlan(
      cropKey: cropKey,
      cropName: cropName,
      language: lang,
      acres: acres,
      ureaKgPerAcre: urea,
      dapKgPerAcre: dap,
      potashKgPerAcre: potash,
      ureaKgTotal: urea * acres,
      dapKgTotal: dap * acres,
      potashKgTotal: potash * acres,
      notes: _notes(lang, levelN, levelP, levelK),
      replyText: _reply(lang, cropName, u, d, p),
    );
  }

  static _Level _level(double v, Range r) {
    if (v < r.min) return _Level.low;
    if (v > r.max) return _Level.high;
    return _Level.ok;
  }

  // ---------------- ਤਿੰਨ ਭਾਸ਼ਾਵਾਂ ਦਾ ਟੈਕਸਟ ----------------

  static const Map<String, Map<String, String>> _nutrient = {
    'en': {'n': 'Nitrogen', 'p': 'Phosphorus', 'k': 'Potash'},
    'hi': {'n': 'नाइट्रोजन', 'p': 'फॉस्फोरस', 'k': 'पोटाश'},
    'pa': {'n': 'ਨਾਈਟ੍ਰੋਜਨ', 'p': 'ਫਾਸਫੋਰਸ', 'k': 'ਪੋਟਾਸ਼'},
  };

  static const Map<String, Map<_Level, String>> _levelText = {
    'en': {
      _Level.low: 'is low in the soil, so the full dose is used.',
      _Level.ok: 'is adequate in the soil, so about three-quarters of the dose is used.',
      _Level.high: 'is high in the soil, so only a quarter of the dose is used.',
    },
    'hi': {
      _Level.low: 'मिट्टी में कम है, इसलिए पूरी मात्रा ली गई है।',
      _Level.ok: 'मिट्टी में ठीक है, इसलिए लगभग तीन-चौथाई मात्रा ली गई है।',
      _Level.high: 'मिट्टी में ज़्यादा है, इसलिए सिर्फ़ एक-चौथाई मात्रा ली गई है।',
    },
    'pa': {
      _Level.low: 'ਮਿੱਟੀ ਵਿੱਚ ਘੱਟ ਹੈ, ਇਸ ਲਈ ਪੂਰੀ ਮਾਤਰਾ ਲਈ ਗਈ ਹੈ।',
      _Level.ok: 'ਮਿੱਟੀ ਵਿੱਚ ਠੀਕ ਹੈ, ਇਸ ਲਈ ਲਗਭਗ ਤਿੰਨ-ਚੌਥਾਈ ਮਾਤਰਾ ਲਈ ਗਈ ਹੈ।',
      _Level.high: 'ਮਿੱਟੀ ਵਿੱਚ ਵੱਧ ਹੈ, ਇਸ ਲਈ ਸਿਰਫ਼ ਇੱਕ-ਚੌਥਾਈ ਮਾਤਰਾ ਲਈ ਗਈ ਹੈ।',
    },
  };

  static const Map<String, String> _splitTip = {
    'en': 'Do not apply all urea at once; split it into two or three doses.',
    'hi': 'पूरा यूरिया एक बार में न डालें, दो-तीन किश्तों में डालें।',
    'pa': 'ਸਾਰਾ ਯੂਰੀਆ ਇੱਕੋ ਵਾਰ ਨਾ ਪਾਓ, ਦੋ-ਤਿੰਨ ਕਿਸ਼ਤਾਂ ਵਿੱਚ ਪਾਓ।',
  };

  static const Map<String, String> _disclaimer = {
    'en': 'This is an estimate. Before applying fertilizer, get your soil tested or ask an agriculture expert.',
    'hi': 'यह सिर्फ़ अंदाज़ा है। खाद डालने से पहले मिट्टी की जांच करवाएं या कृषि विशेषज्ञ से सलाह लें।',
    'pa': 'ਇਹ ਸਿਰਫ਼ ਅੰਦਾਜ਼ਾ ਹੈ। ਖਾਦ ਪਾਉਣ ਤੋਂ ਪਹਿਲਾਂ ਮਿੱਟੀ ਦੀ ਜਾਂਚ ਕਰਵਾਓ ਜਾਂ ਖੇਤੀ ਮਾਹਿਰ ਦੀ ਸਲਾਹ ਲਓ।',
  };

  static List<String> _notes(String lang, _Level n, _Level p, _Level k) {
    final names = _nutrient[lang]!;
    final texts = _levelText[lang]!;
    return [
      '${names['n']} ${texts[n]}',
      '${names['p']} ${texts[p]}',
      '${names['k']} ${texts[k]}',
      _splitTip[lang]!,
      _disclaimer[lang]!,
    ];
  }

  /// ਬੋਲਣ ਵਾਲਾ ਛੋਟਾ ਜਵਾਬ। ਅੰਕ ਪੂਰੇ ਕਿੱਲੋ ਵਿੱਚ, ਤਾਂ ਜੋ ਬੋਲਣ ਵਿੱਚ ਸੌਖੇ ਹੋਣ।
  static String _reply(String lang, String crop, int u, int d, int p) {
    switch (lang) {
      case 'pa':
        return '$crop ਲਈ ਪ੍ਰਤੀ ਏਕੜ ਲਗਭਗ $u ਕਿੱਲੋ ਯੂਰੀਆ, $d ਕਿੱਲੋ ਡੀ ਏ ਪੀ ਅਤੇ '
            '$p ਕਿੱਲੋ ਪੋਟਾਸ਼ ਪਾਓ। ਇਹ ਅੰਦਾਜ਼ਾ ਹੈ, ਪਾਉਣ ਤੋਂ ਪਹਿਲਾਂ ਮਿੱਟੀ ਦੀ ਜਾਂਚ ਕਰਵਾਓ।';
      case 'hi':
        return '$crop के लिए प्रति एकड़ लगभग $u किलो यूरिया, $d किलो डी ए पी और '
            '$p किलो पोटाश डालें। यह अंदाज़ा है, डालने से पहले मिट्टी की जांच करवाएं।';
      default:
        return 'For $crop, apply about $u kg of urea, $d kg of DAP and '
            '$p kg of potash per acre. This is an estimate; get your soil tested first.';
    }
  }
}