import 'dart:convert';
import 'dart:io';

class ForestPrediction {
  final String label;
  final double probability;
  ForestPrediction(this.label, this.probability);
}

class _Tree {
  final List<int> feature; // -1 = ਪੱਤਾ
  final List<double> threshold;
  final List<int> left;
  final List<int> right;
  final List<List<double>?> value;

  _Tree(this.feature, this.threshold, this.left, this.right, this.value);

  factory _Tree.fromJson(Map<String, dynamic> j) {
    List<int> ints(String k) =>
        (j[k] as List).map((e) => (e as num).toInt()).toList();
    return _Tree(
      ints('f'),
      (j['t'] as List).map((e) => (e as num).toDouble()).toList(),
      ints('l'),
      ints('r'),
      (j['v'] as List)
          .map((e) => e == null
              ? null
              : (e as List).map((p) => (p as num).toDouble()).toList())
          .toList(),
    );
  }

  /// ਨਿਯਮ: x[f] <= t ਹੋਵੇ ਤਾਂ ਖੱਬੇ, ਨਹੀਂ ਤਾਂ ਸੱਜੇ।
  List<double> leafFor(List<double> x) {
    var node = 0;
    var guard = 0;
    while (feature[node] != -1) {
      node = x[feature[node]] <= threshold[node] ? left[node] : right[node];
      if (++guard > feature.length) {
        throw StateError('Tree loop detected');
      }
    }
    return value[node]!;
  }
}

/// Random Forest ਮਾਡਲ, JSON ਫਾਈਲ ਤੋਂ ਪੜ੍ਹਿਆ ਹੋਇਆ।
/// ਇਨਪੁੱਟ ਦਾ ਕ੍ਰਮ: N, P, K, temperature, rainfall (ਮਹੀਨੇ ਦੀ ਔਸਤ)।
class CropForest {
  final List<String> classes;
  final List<_Tree> _trees;

  CropForest._(this.classes, this._trees);

  static const assetPath = 'assets/crop_forest.json';
  static CropForest? _cached;

  /// ਫਾਈਲ ਨਾ ਮਿਲੇ ਜਾਂ ਖ਼ਰਾਬ ਹੋਵੇ ਤਾਂ null ਮੋੜਦੀ ਹੈ।
  /// ਸਰਵਰ ਨੂੰ kisan_voice_ai_server ਫੋਲਡਰ ਵਿੱਚੋਂ ਚਲਾਉਣਾ ਜ਼ਰੂਰੀ ਹੈ।
  static Future<CropForest?> load() async {
    if (_cached != null) return _cached;
    final file = File(assetPath);
    if (!await file.exists()) return null;

    final j = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
    _cached = CropForest._(
      (j['classes'] as List).map((e) => e as String).toList(),
      (j['trees'] as List)
          .map((t) => _Tree.fromJson(t as Map<String, dynamic>))
          .toList(),
    );
    return _cached;
  }

  List<ForestPrediction> predict(List<double> x, {int topN = 3}) {
    final total = List<double>.filled(classes.length, 0);
    for (final tree in _trees) {
      final leaf = tree.leafFor(x);
      for (var i = 0; i < total.length; i++) {
        total[i] += leaf[i];
      }
    }

    final results = [
      for (var i = 0; i < total.length; i++)
        ForestPrediction(classes[i], total[i] / _trees.length),
    ]..sort((a, b) => b.probability.compareTo(a.probability));

    return results.take(topN).toList();
  }
}