/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:kisan_voice_ai_client/src/protocol/protocol.dart' as _iigmv69k;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class CropRecommendation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CropRecommendation._({
    required this.cropKey,
    required this.cropNameEn,
    required this.cropNameHi,
    required this.cropNamePa,
    required this.score,
    required this.reasons,
  });

  factory CropRecommendation({
    required String cropKey,
    required String cropNameEn,
    required String cropNameHi,
    required String cropNamePa,
    required int score,
    required List<String> reasons,
  }) = _CropRecommendationImpl;

  factory CropRecommendation.fromJson(Map<String, dynamic> jsonSerialization) {
    return CropRecommendation(
      cropKey: jsonSerialization['cropKey'] as String,
      cropNameEn: jsonSerialization['cropNameEn'] as String,
      cropNameHi: jsonSerialization['cropNameHi'] as String,
      cropNamePa: jsonSerialization['cropNamePa'] as String,
      score: jsonSerialization['score'] as int,
      reasons: _iigmv69k.Protocol().deserialize<List<String>>(
        jsonSerialization['reasons'],
      ),
    );
  }

  String cropKey;

  String cropNameEn;

  String cropNameHi;

  String cropNamePa;

  int score;

  List<String> reasons;

  /// Returns a shallow copy of this [CropRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CropRecommendation copyWith({
    String? cropKey,
    String? cropNameEn,
    String? cropNameHi,
    String? cropNamePa,
    int? score,
    List<String>? reasons,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CropRecommendation',
      'cropKey': cropKey,
      'cropNameEn': cropNameEn,
      'cropNameHi': cropNameHi,
      'cropNamePa': cropNamePa,
      'score': score,
      'reasons': reasons.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CropRecommendation',
      'cropKey': cropKey,
      'cropNameEn': cropNameEn,
      'cropNameHi': cropNameHi,
      'cropNamePa': cropNamePa,
      'score': score,
      'reasons': reasons.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CropRecommendationImpl extends CropRecommendation {
  _CropRecommendationImpl({
    required String cropKey,
    required String cropNameEn,
    required String cropNameHi,
    required String cropNamePa,
    required int score,
    required List<String> reasons,
  }) : super._(
         cropKey: cropKey,
         cropNameEn: cropNameEn,
         cropNameHi: cropNameHi,
         cropNamePa: cropNamePa,
         score: score,
         reasons: reasons,
       );

  /// Returns a shallow copy of this [CropRecommendation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CropRecommendation copyWith({
    String? cropKey,
    String? cropNameEn,
    String? cropNameHi,
    String? cropNamePa,
    int? score,
    List<String>? reasons,
  }) {
    return CropRecommendation(
      cropKey: cropKey ?? this.cropKey,
      cropNameEn: cropNameEn ?? this.cropNameEn,
      cropNameHi: cropNameHi ?? this.cropNameHi,
      cropNamePa: cropNamePa ?? this.cropNamePa,
      score: score ?? this.score,
      reasons: reasons ?? this.reasons.map((e0) => e0).toList(),
    );
  }
}
