import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/crop_engine.dart';

class CropEndpoint extends Endpoint {
  /// Scores crops for the given inputs, saves the query, and returns it
  /// (including the top 3 recommendations).
  Future<FarmerQuery> recommend(
    Session session,
    SoilWeatherInput input,
    String deviceId,
    String language,
  ) async {
    _validate(input);

    final lang = CropEngine.supportedLanguages.contains(language) ? language : 'en';
    final recs = CropEngine.recommend(input, language: lang);

    final query = FarmerQuery(
      deviceId: deviceId,
      createdAt: DateTime.now().toUtc(),
      language: lang,
      latitude: input.latitude,
      longitude: input.longitude,
      nitrogen: input.nitrogen,
      phosphorus: input.phosphorus,
      potassium: input.potassium,
      temperature: input.temperature,
      rainfall: input.rainfall,
      topCrop: recs.first.cropKey,
      recommendations: recs,
    );

    return await FarmerQuery.db.insertRow(session, query);
  }

  /// Past advice for this device, newest first.
  Future<List<FarmerQuery>> history(
    Session session,
    String deviceId, {
    int limit = 20,
  }) async {
    return await FarmerQuery.db.find(
      session,
      where: (t) => t.deviceId.equals(deviceId),
      orderByList: (t) => [t.createdAt.desc()],
      limit: limit.clamp(1, 100),
    );
  }

  void _validate(SoilWeatherInput i) {
    void check(String name, double v, double min, double max) {
      if (v.isNaN || v < min || v > max) {
        throw ArgumentError('$name must be between $min and $max (got $v)');
      }
    }

    check('nitrogen', i.nitrogen, 0, 400);
    check('phosphorus', i.phosphorus, 0, 200);
    check('potassium', i.potassium, 0, 300);
    check('temperature', i.temperature, -5, 55);
    check('rainfall', i.rainfall, 0, 3000);
  }
}