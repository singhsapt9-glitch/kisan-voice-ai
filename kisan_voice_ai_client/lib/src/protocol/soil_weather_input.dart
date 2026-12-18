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

abstract class SoilWeatherInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SoilWeatherInput._({
    required this.nitrogen,
    required this.phosphorus,
    required this.potassium,
    required this.temperature,
    required this.rainfall,
    this.latitude,
    this.longitude,
  });

  factory SoilWeatherInput({
    required double nitrogen,
    required double phosphorus,
    required double potassium,
    required double temperature,
    required double rainfall,
    double? latitude,
    double? longitude,
  }) = _SoilWeatherInputImpl;

  factory SoilWeatherInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return SoilWeatherInput(
      nitrogen: (jsonSerialization['nitrogen'] as num).toDouble(),
      phosphorus: (jsonSerialization['phosphorus'] as num).toDouble(),
      potassium: (jsonSerialization['potassium'] as num).toDouble(),
      temperature: (jsonSerialization['temperature'] as num).toDouble(),
      rainfall: (jsonSerialization['rainfall'] as num).toDouble(),
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
    );
  }

  double nitrogen;

  double phosphorus;

  double potassium;

  double temperature;

  double rainfall;

  double? latitude;

  double? longitude;

  /// Returns a shallow copy of this [SoilWeatherInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SoilWeatherInput copyWith({
    double? nitrogen,
    double? phosphorus,
    double? potassium,
    double? temperature,
    double? rainfall,
    double? latitude,
    double? longitude,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SoilWeatherInput',
      'nitrogen': nitrogen,
      'phosphorus': phosphorus,
      'potassium': potassium,
      'temperature': temperature,
      'rainfall': rainfall,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SoilWeatherInput',
      'nitrogen': nitrogen,
      'phosphorus': phosphorus,
      'potassium': potassium,
      'temperature': temperature,
      'rainfall': rainfall,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SoilWeatherInputImpl extends SoilWeatherInput {
  _SoilWeatherInputImpl({
    required double nitrogen,
    required double phosphorus,
    required double potassium,
    required double temperature,
    required double rainfall,
    double? latitude,
    double? longitude,
  }) : super._(
         nitrogen: nitrogen,
         phosphorus: phosphorus,
         potassium: potassium,
         temperature: temperature,
         rainfall: rainfall,
         latitude: latitude,
         longitude: longitude,
       );

  /// Returns a shallow copy of this [SoilWeatherInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SoilWeatherInput copyWith({
    double? nitrogen,
    double? phosphorus,
    double? potassium,
    double? temperature,
    double? rainfall,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
  }) {
    return SoilWeatherInput(
      nitrogen: nitrogen ?? this.nitrogen,
      phosphorus: phosphorus ?? this.phosphorus,
      potassium: potassium ?? this.potassium,
      temperature: temperature ?? this.temperature,
      rainfall: rainfall ?? this.rainfall,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
    );
  }
}
