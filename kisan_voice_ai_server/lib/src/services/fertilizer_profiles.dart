/// ਹਰ ਫਸਲ ਲਈ ਪ੍ਰਤੀ ਏਕੜ ਪੌਸ਼ਟਿਕ ਤੱਤਾਂ ਦੀ ਲੋੜ (ਕਿੱਲੋ ਵਿੱਚ)।
///
/// ⚠️ ਇਹ ਮੁੱਲ ਡੈਮੋ ਲਈ ਮੋਟੇ ਅੰਦਾਜ਼ੇ ਹਨ, ਮੇਰੀ ਯਾਦ ਤੋਂ ਲਏ ਗਏ ਹਨ ਅਤੇ ਮੈਂ
/// ਇਨ੍ਹਾਂ ਨੂੰ ਕਿਸੇ ਸਰਕਾਰੀ ਸਰੋਤ ਤੋਂ ਹੁਣੇ ਪੱਕਾ ਨਹੀਂ ਕੀਤਾ।
/// ਅਸਲੀ ਵਰਤੋਂ ਤੋਂ ਪਹਿਲਾਂ ਹਰ ਅੰਕ PAU ਦੀ "Package of Practices" ਅਤੇ
/// ਆਪਣੇ ਇਲਾਕੇ ਦੀ ਮਿੱਟੀ ਦੀ ਜਾਂਚ ਨਾਲ ਮਿਲਾਓ। ਬਦਲਣਾ ਹੋਵੇ ਤਾਂ ਸਿਰਫ਼ ਇਸ ਫਾਈਲ ਵਿੱਚ ਬਦਲੋ।
///
/// n   = ਨਾਈਟ੍ਰੋਜਨ (N)
/// p2o5 = ਫਾਸਫੋਰਸ (P₂O₅)
/// k2o = ਪੋਟਾਸ਼ (K₂O)
class FertilizerNeed {
  final double n;
  final double p2o5;
  final double k2o;

  const FertilizerNeed({
    required this.n,
    required this.p2o5,
    required this.k2o,
  });
}

/// ਕੁੰਜੀਆਂ crop_profiles.dart ਦੀਆਂ ਫਸਲ-ਕੁੰਜੀਆਂ ਨਾਲ ਬਿਲਕੁਲ ਮੇਲ ਖਾਂਦੀਆਂ ਹਨ।
/// (ਕਿੱਲੋ ਪ੍ਰਤੀ ਏਕੜ, ਸਿਰਫ਼ ਪੌਸ਼ਟਿਕ ਤੱਤ, ਖਾਦ ਦਾ ਭਾਰ ਨਹੀਂ)
const Map<String, FertilizerNeed> fertilizerNeeds = {
  'wheat': FertilizerNeed(n: 50, p2o5: 25, k2o: 12),
  'rice': FertilizerNeed(n: 60, p2o5: 12, k2o: 12),
  'maize': FertilizerNeed(n: 60, p2o5: 24, k2o: 12),
  'cotton': FertilizerNeed(n: 60, p2o5: 24, k2o: 12),
  'sugarcane': FertilizerNeed(n: 75, p2o5: 25, k2o: 25),
  'mustard': FertilizerNeed(n: 35, p2o5: 12, k2o: 8),
  'moong': FertilizerNeed(n: 6, p2o5: 16, k2o: 0),
  'potato': FertilizerNeed(n: 100, p2o5: 25, k2o: 25),
};

/// ਕੋਈ ਫਸਲ ਸਾਰਣੀ ਵਿੱਚ ਨਾ ਹੋਵੇ ਤਾਂ ਵਰਤਣ ਲਈ ਸੁਰੱਖਿਅਤ ਮੱਧਮ ਮੁੱਲ।
const FertilizerNeed defaultFertilizerNeed =
    FertilizerNeed(n: 50, p2o5: 20, k2o: 10);