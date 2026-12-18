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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class MlPrediction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MlPrediction._({
    required this.cropKey,
    required this.cropNameEn,
    required this.cropNameHi,
    required this.cropNamePa,
    required this.confidence,
  });

  factory MlPrediction({
    required String cropKey,
    required String cropNameEn,
    required String cropNameHi,
    required String cropNamePa,
    required int confidence,
  }) = _MlPredictionImpl;

  factory MlPrediction.fromJson(Map<String, dynamic> jsonSerialization) {
    return MlPrediction(
      cropKey: jsonSerialization['cropKey'] as String,
      cropNameEn: jsonSerialization['cropNameEn'] as String,
      cropNameHi: jsonSerialization['cropNameHi'] as String,
      cropNamePa: jsonSerialization['cropNamePa'] as String,
      confidence: jsonSerialization['confidence'] as int,
    );
  }

  String cropKey;

  String cropNameEn;

  String cropNameHi;

  String cropNamePa;

  int confidence;

  /// Returns a shallow copy of this [MlPrediction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MlPrediction copyWith({
    String? cropKey,
    String? cropNameEn,
    String? cropNameHi,
    String? cropNamePa,
    int? confidence,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MlPrediction',
      'cropKey': cropKey,
      'cropNameEn': cropNameEn,
      'cropNameHi': cropNameHi,
      'cropNamePa': cropNamePa,
      'confidence': confidence,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MlPrediction',
      'cropKey': cropKey,
      'cropNameEn': cropNameEn,
      'cropNameHi': cropNameHi,
      'cropNamePa': cropNamePa,
      'confidence': confidence,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MlPredictionImpl extends MlPrediction {
  _MlPredictionImpl({
    required String cropKey,
    required String cropNameEn,
    required String cropNameHi,
    required String cropNamePa,
    required int confidence,
  }) : super._(
         cropKey: cropKey,
         cropNameEn: cropNameEn,
         cropNameHi: cropNameHi,
         cropNamePa: cropNamePa,
         confidence: confidence,
       );

  /// Returns a shallow copy of this [MlPrediction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MlPrediction copyWith({
    String? cropKey,
    String? cropNameEn,
    String? cropNameHi,
    String? cropNamePa,
    int? confidence,
  }) {
    return MlPrediction(
      cropKey: cropKey ?? this.cropKey,
      cropNameEn: cropNameEn ?? this.cropNameEn,
      cropNameHi: cropNameHi ?? this.cropNameHi,
      cropNamePa: cropNamePa ?? this.cropNamePa,
      confidence: confidence ?? this.confidence,
    );
  }
}
