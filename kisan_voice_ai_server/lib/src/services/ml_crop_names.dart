class MlCropName {
  final String en;
  final String hi;
  final String pa;
  const MlCropName(this.en, this.hi, this.pa);
}

const Map<String, MlCropName> mlCropNames = {
  'rice': MlCropName('Rice', 'धान', 'ਝੋਨਾ'),
  'maize': MlCropName('Maize', 'मक्का', 'ਮੱਕੀ'),
  'chickpea': MlCropName('Chickpea (Gram)', 'चना', 'ਛੋਲੇ'),
  'kidneybeans': MlCropName('Kidney beans', 'राजमा', 'ਰਾਜਮਾਂਹ'),
  'pigeonpeas': MlCropName('Pigeon pea (Arhar)', 'अरहर', 'ਅਰਹਰ'),
  'mothbeans': MlCropName('Moth bean', 'मोठ', 'ਮੋਠ'),
  'mungbean': MlCropName('Moong (Green gram)', 'मूंग', 'ਮੂੰਗੀ'),
  'blackgram': MlCropName('Black gram (Urad)', 'उड़द', 'ਮਾਂਹ'),
  'lentil': MlCropName('Lentil (Masoor)', 'मसूर', 'ਮਸਰ'),
  'pomegranate': MlCropName('Pomegranate', 'अनार', 'ਅਨਾਰ'),
  'banana': MlCropName('Banana', 'केला', 'ਕੇਲਾ'),
  'mango': MlCropName('Mango', 'आम', 'ਅੰਬ'),
  'grapes': MlCropName('Grapes', 'अंगूर', 'ਅੰਗੂਰ'),
  'watermelon': MlCropName('Watermelon', 'तरबूज़', 'ਤਰਬੂਜ਼'),
  'muskmelon': MlCropName('Muskmelon', 'खरबूज़ा', 'ਖਰਬੂਜ਼ਾ'),
  'apple': MlCropName('Apple', 'सेब', 'ਸੇਬ'),
  'orange': MlCropName('Orange', 'संतरा', 'ਸੰਤਰਾ'),
  'papaya': MlCropName('Papaya', 'पपीता', 'ਪਪੀਤਾ'),
  'coconut': MlCropName('Coconut', 'नारियल', 'ਨਾਰੀਅਲ'),
  'cotton': MlCropName('Cotton', 'कपास', 'ਕਪਾਹ'),
  'jute': MlCropName('Jute', 'जूट', 'ਪਟਸਨ'),
  'coffee': MlCropName('Coffee', 'कॉफ़ी', 'ਕੌਫ਼ੀ'),
};

MlCropName mlCropNameFor(String label) {
  return mlCropNames[label] ?? MlCropName(label, label, label);
}