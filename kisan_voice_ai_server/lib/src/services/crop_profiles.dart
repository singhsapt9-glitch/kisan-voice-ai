/// Ideal growing conditions per crop.
/// NOTE: values are indicative (Punjab-oriented) for the demo.
/// Verify against PAU / ICAR guidelines before real-world use.
enum Factor { nitrogen, phosphorus, potassium, temperature, rainfall }

class Range {
  final double min;
  final double max;
  const Range(this.min, this.max);
  double get width => max - min;
}

class CropProfile {
  final String key;
  final String nameEn;
  final String nameHi;
  final String namePa;
  final Map<Factor, Range> ranges;

  const CropProfile({
    required this.key,
    required this.nameEn,
    required this.nameHi,
    required this.namePa,
    required this.ranges,
  });
}

/// How much each factor contributes to the 0-100 score (sums to 1.0).
const Map<Factor, double> factorWeights = {
  Factor.temperature: 0.25,
  Factor.rainfall: 0.25,
  Factor.nitrogen: 0.20,
  Factor.phosphorus: 0.15,
  Factor.potassium: 0.15,
};

// N, P, K in kg/ha | temperature in °C | rainfall in mm per season
const List<CropProfile> cropProfiles = [
  CropProfile(
    key: 'wheat',
    nameEn: 'Wheat',
    nameHi: 'गेहूं',
    namePa: 'ਕਣਕ',
    ranges: {
      Factor.nitrogen: Range(80, 120),
      Factor.phosphorus: Range(40, 60),
      Factor.potassium: Range(30, 50),
      Factor.temperature: Range(12, 25),
      Factor.rainfall: Range(350, 700),
    },
  ),
  CropProfile(
    key: 'rice',
    nameEn: 'Rice',
    nameHi: 'धान',
    namePa: 'ਝੋਨਾ',
    ranges: {
      Factor.nitrogen: Range(80, 120),
      Factor.phosphorus: Range(40, 60),
      Factor.potassium: Range(40, 60),
      Factor.temperature: Range(22, 32),
      Factor.rainfall: Range(1000, 1800),
    },
  ),
  CropProfile(
    key: 'maize',
    nameEn: 'Maize',
    nameHi: 'मक्का',
    namePa: 'ਮੱਕੀ',
    ranges: {
      Factor.nitrogen: Range(100, 150),
      Factor.phosphorus: Range(50, 70),
      Factor.potassium: Range(40, 60),
      Factor.temperature: Range(21, 30),
      Factor.rainfall: Range(500, 900),
    },
  ),
  CropProfile(
    key: 'cotton',
    nameEn: 'Cotton',
    nameHi: 'कपास',
    namePa: 'ਕਪਾਹ',
    ranges: {
      Factor.nitrogen: Range(100, 150),
      Factor.phosphorus: Range(40, 60),
      Factor.potassium: Range(40, 60),
      Factor.temperature: Range(21, 35),
      Factor.rainfall: Range(500, 900),
    },
  ),
  CropProfile(
    key: 'sugarcane',
    nameEn: 'Sugarcane',
    nameHi: 'गन्ना',
    namePa: 'ਗੰਨਾ',
    ranges: {
      Factor.nitrogen: Range(150, 250),
      Factor.phosphorus: Range(60, 80),
      Factor.potassium: Range(80, 120),
      Factor.temperature: Range(21, 32),
      Factor.rainfall: Range(1000, 1500),
    },
  ),
  CropProfile(
    key: 'mustard',
    nameEn: 'Mustard',
    nameHi: 'सरसों',
    namePa: 'ਸਰ੍ਹੋਂ',
    ranges: {
      Factor.nitrogen: Range(60, 100),
      Factor.phosphorus: Range(30, 50),
      Factor.potassium: Range(20, 40),
      Factor.temperature: Range(10, 25),
      Factor.rainfall: Range(250, 500),
    },
  ),
  CropProfile(
    key: 'moong',
    nameEn: 'Moong (Green gram)',
    nameHi: 'मूंग',
    namePa: 'ਮੂੰਗੀ',
    ranges: {
      Factor.nitrogen: Range(15, 30),
      Factor.phosphorus: Range(40, 60),
      Factor.potassium: Range(20, 40),
      Factor.temperature: Range(25, 35),
      Factor.rainfall: Range(400, 650),
    },
  ),
  CropProfile(
    key: 'potato',
    nameEn: 'Potato',
    nameHi: 'आलू',
    namePa: 'ਆਲੂ',
    ranges: {
      Factor.nitrogen: Range(120, 180),
      Factor.phosphorus: Range(60, 90),
      Factor.potassium: Range(100, 150),
      Factor.temperature: Range(15, 25),
      Factor.rainfall: Range(400, 600),
    },
  ),
];