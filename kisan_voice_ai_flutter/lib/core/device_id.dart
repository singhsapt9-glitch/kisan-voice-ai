import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

/// ਲੌਗਇਨ ਦੀ ਥਾਂ: ਹਰ ਇੰਸਟਾਲ ਲਈ ਇੱਕ ਵਾਰ ਬਣਨ ਵਾਲੀ ਰੈਂਡਮ ਆਈਡੀ।
/// ਇਸੇ ਨਾਲ ਡਾਟਾਬੇਸ ਵਿੱਚ ਕਿਸਾਨ ਦੀ ਪੁਰਾਣੀ ਸਲਾਹ ਲੱਭੀ ਜਾਂਦੀ ਹੈ।
class DeviceId {
  static String? _cached;

  static Future<String> get() async {
    if (_cached != null) return _cached!;

    final prefs = await SharedPreferences.getInstance();
    var id = prefs.getString('device_id');

    if (id == null) {
      final rnd = Random.secure().nextInt(1000000000);
      id = 'dev-${DateTime.now().microsecondsSinceEpoch}-$rnd';
      await prefs.setString('device_id', id);
    }

    _cached = id;
    return id;
  }
}