import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/crop_forest.dart';
import '../services/ml_crop_names.dart';

class MlEndpoint extends Endpoint {
  /// ਐਪ ਵਿੱਚ ਮੀਂਹ ਪੂਰੇ ਸੀਜ਼ਨ ਦਾ ਹੈ, ਜਦਕਿ ਮਾਡਲ ਦਾ ਡਾਟਾਸੈੱਟ (20-298 mm)
  /// ਮਹੀਨੇ ਦੀ ਔਸਤ ਵਰਗਾ ਲੱਗਦਾ ਹੈ। ਇਹ ਇੱਕ ਮੋਟਾ ਅੰਦਾਜ਼ਾ ਹੈ ਕਿ ਸੀਜ਼ਨ ਲਗਭਗ
  /// 4 ਮਹੀਨਿਆਂ ਦਾ ਹੈ। ਡਾਟਾਸੈੱਟ ਦਾ ਵੇਰਵਾ ਪੜ੍ਹ ਕੇ ਪੱਕਾ ਕਰੋ, ਬਦਲਣਾ ਹੋਵੇ ਤਾਂ ਇੱਥੇ।
  static const double seasonMonths = 4;

  /// ML ਮਾਡਲ ਦੀ "ਦੂਜੀ ਰਾਇ": ਸਿਖਰਲੀਆਂ 3 ਫਸਲਾਂ ਅਤੇ ਭਰੋਸਾ (%)।
  /// ਮਾਡਲ ਫਾਈਲ ਨਾ ਮਿਲੇ ਜਾਂ ਕੋਈ ਗਲਤੀ ਆਵੇ ਤਾਂ ਖਾਲੀ ਸੂਚੀ ਮੋੜਦਾ ਹੈ,
  /// ਤਾਂ ਜੋ ਐਪ ਦੀ ਬਾਕੀ ਸਲਾਹ ਕਦੇ ਨਾ ਰੁਕੇ।
  Future<List<MlPrediction>> predict(
    Session session,
    SoilWeatherInput input,
  ) async {
    try {
      final forest = await CropForest.load();
      if (forest == null) {
        session.log('assets/crop_forest.json not found. '
            'Run the server from the kisan_voice_ai_server folder.',
            level: LogLevel.warning);
        return [];
      }

      final x = <double>[
        input.nitrogen,
        input.phosphorus,
        input.potassium,
        input.temperature,
        input.rainfall / seasonMonths,
      ];
      if (x.any((v) => v.isNaN || v.isInfinite)) return [];

      return forest.predict(x).map((p) {
        final n = mlCropNameFor(p.label);
        return MlPrediction(
          cropKey: p.label,
          cropNameEn: n.en,
          cropNameHi: n.hi,
          cropNamePa: n.pa,
          confidence: (p.probability * 100).round().clamp(0, 100),
        );
      }).toList();
    } catch (e) {
      session.log('ML predict failed: $e', level: LogLevel.warning);
      return [];
    }
  }
}