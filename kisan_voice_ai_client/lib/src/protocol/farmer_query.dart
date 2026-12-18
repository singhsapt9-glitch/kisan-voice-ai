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
import 'crop_recommendation.dart' as _iu4xdlhy;

abstract class FarmerQuery
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FarmerQuery._({
    this.id,
    required this.deviceId,
    required this.createdAt,
    required this.language,
    this.latitude,
    this.longitude,
    required this.nitrogen,
    required this.phosphorus,
    required this.potassium,
    required this.temperature,
    required this.rainfall,
    this.transcript,
    required this.topCrop,
    required this.recommendations,
  });

  factory FarmerQuery({
    int? id,
    required String deviceId,
    required DateTime createdAt,
    required String language,
    double? latitude,
    double? longitude,
    required double nitrogen,
    required double phosphorus,
    required double potassium,
    required double temperature,
    required double rainfall,
    String? transcript,
    required String topCrop,
    required List<_iu4xdlhy.CropRecommendation> recommendations,
  }) = _FarmerQueryImpl;

  factory FarmerQuery.fromJson(Map<String, dynamic> jsonSerialization) {
    return FarmerQuery(
      id: jsonSerialization['id'] as int?,
      deviceId: jsonSerialization['deviceId'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      language: jsonSerialization['language'] as String,
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
      nitrogen: (jsonSerialization['nitrogen'] as num).toDouble(),
      phosphorus: (jsonSerialization['phosphorus'] as num).toDouble(),
      potassium: (jsonSerialization['potassium'] as num).toDouble(),
      temperature: (jsonSerialization['temperature'] as num).toDouble(),
      rainfall: (jsonSerialization['rainfall'] as num).toDouble(),
      transcript: jsonSerialization['transcript'] as String?,
      topCrop: jsonSerialization['topCrop'] as String,
      recommendations: _iigmv69k.Protocol()
          .deserialize<List<_iu4xdlhy.CropRecommendation>>(
            jsonSerialization['recommendations'],
          ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String deviceId;

  DateTime createdAt;

  String language;

  double? latitude;

  double? longitude;

  double nitrogen;

  double phosphorus;

  double potassium;

  double temperature;

  double rainfall;

  String? transcript;

  String topCrop;

  List<_iu4xdlhy.CropRecommendation> recommendations;

  /// Returns a shallow copy of this [FarmerQuery]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FarmerQuery copyWith({
    int? id,
    String? deviceId,
    DateTime? createdAt,
    String? language,
    double? latitude,
    double? longitude,
    double? nitrogen,
    double? phosphorus,
    double? potassium,
    double? temperature,
    double? rainfall,
    String? transcript,
    String? topCrop,
    List<_iu4xdlhy.CropRecommendation>? recommendations,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FarmerQuery',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'createdAt': createdAt.toJson(),
      'language': language,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'nitrogen': nitrogen,
      'phosphorus': phosphorus,
      'potassium': potassium,
      'temperature': temperature,
      'rainfall': rainfall,
      if (transcript != null) 'transcript': transcript,
      'topCrop': topCrop,
      'recommendations': recommendations.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FarmerQuery',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'createdAt': createdAt.toJson(),
      'language': language,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'nitrogen': nitrogen,
      'phosphorus': phosphorus,
      'potassium': potassium,
      'temperature': temperature,
      'rainfall': rainfall,
      if (transcript != null) 'transcript': transcript,
      'topCrop': topCrop,
      'recommendations': recommendations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FarmerQueryImpl extends FarmerQuery {
  _FarmerQueryImpl({
    int? id,
    required String deviceId,
    required DateTime createdAt,
    required String language,
    double? latitude,
    double? longitude,
    required double nitrogen,
    required double phosphorus,
    required double potassium,
    required double temperature,
    required double rainfall,
    String? transcript,
    required String topCrop,
    required List<_iu4xdlhy.CropRecommendation> recommendations,
  }) : super._(
         id: id,
         deviceId: deviceId,
         createdAt: createdAt,
         language: language,
         latitude: latitude,
         longitude: longitude,
         nitrogen: nitrogen,
         phosphorus: phosphorus,
         potassium: potassium,
         temperature: temperature,
         rainfall: rainfall,
         transcript: transcript,
         topCrop: topCrop,
         recommendations: recommendations,
       );

  /// Returns a shallow copy of this [FarmerQuery]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FarmerQuery copyWith({
    Object? id = _Undefined,
    String? deviceId,
    DateTime? createdAt,
    String? language,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
    double? nitrogen,
    double? phosphorus,
    double? potassium,
    double? temperature,
    double? rainfall,
    Object? transcript = _Undefined,
    String? topCrop,
    List<_iu4xdlhy.CropRecommendation>? recommendations,
  }) {
    return FarmerQuery(
      id: id is int? ? id : this.id,
      deviceId: deviceId ?? this.deviceId,
      createdAt: createdAt ?? this.createdAt,
      language: language ?? this.language,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
      nitrogen: nitrogen ?? this.nitrogen,
      phosphorus: phosphorus ?? this.phosphorus,
      potassium: potassium ?? this.potassium,
      temperature: temperature ?? this.temperature,
      rainfall: rainfall ?? this.rainfall,
      transcript: transcript is String? ? transcript : this.transcript,
      topCrop: topCrop ?? this.topCrop,
      recommendations:
          recommendations ??
          this.recommendations.map((e0) => e0.copyWith()).toList(),
    );
  }
}
