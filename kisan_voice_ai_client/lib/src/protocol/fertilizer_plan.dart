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
import 'dart:typed_data' as _idt;
import 'package:kisan_voice_ai_client/src/protocol/protocol.dart' as _iigmv69k;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class FertilizerPlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FertilizerPlan._({
    required this.cropKey,
    required this.cropName,
    required this.language,
    required this.acres,
    required this.ureaKgPerAcre,
    required this.dapKgPerAcre,
    required this.potashKgPerAcre,
    required this.ureaKgTotal,
    required this.dapKgTotal,
    required this.potashKgTotal,
    required this.notes,
    required this.replyText,
    this.audio,
    this.audioMimeType,
  });

  factory FertilizerPlan({
    required String cropKey,
    required String cropName,
    required String language,
    required double acres,
    required double ureaKgPerAcre,
    required double dapKgPerAcre,
    required double potashKgPerAcre,
    required double ureaKgTotal,
    required double dapKgTotal,
    required double potashKgTotal,
    required List<String> notes,
    required String replyText,
    _idt.ByteData? audio,
    String? audioMimeType,
  }) = _FertilizerPlanImpl;

  factory FertilizerPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return FertilizerPlan(
      cropKey: jsonSerialization['cropKey'] as String,
      cropName: jsonSerialization['cropName'] as String,
      language: jsonSerialization['language'] as String,
      acres: (jsonSerialization['acres'] as num).toDouble(),
      ureaKgPerAcre: (jsonSerialization['ureaKgPerAcre'] as num).toDouble(),
      dapKgPerAcre: (jsonSerialization['dapKgPerAcre'] as num).toDouble(),
      potashKgPerAcre: (jsonSerialization['potashKgPerAcre'] as num).toDouble(),
      ureaKgTotal: (jsonSerialization['ureaKgTotal'] as num).toDouble(),
      dapKgTotal: (jsonSerialization['dapKgTotal'] as num).toDouble(),
      potashKgTotal: (jsonSerialization['potashKgTotal'] as num).toDouble(),
      notes: _iigmv69k.Protocol().deserialize<List<String>>(
        jsonSerialization['notes'],
      ),
      replyText: jsonSerialization['replyText'] as String,
      audio: jsonSerialization['audio'] == null
          ? null
          : _isc.ByteDataJsonExtension.fromJson(jsonSerialization['audio']),
      audioMimeType: jsonSerialization['audioMimeType'] as String?,
    );
  }

  String cropKey;

  String cropName;

  String language;

  double acres;

  double ureaKgPerAcre;

  double dapKgPerAcre;

  double potashKgPerAcre;

  double ureaKgTotal;

  double dapKgTotal;

  double potashKgTotal;

  List<String> notes;

  String replyText;

  _idt.ByteData? audio;

  String? audioMimeType;

  /// Returns a shallow copy of this [FertilizerPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FertilizerPlan copyWith({
    String? cropKey,
    String? cropName,
    String? language,
    double? acres,
    double? ureaKgPerAcre,
    double? dapKgPerAcre,
    double? potashKgPerAcre,
    double? ureaKgTotal,
    double? dapKgTotal,
    double? potashKgTotal,
    List<String>? notes,
    String? replyText,
    _idt.ByteData? audio,
    String? audioMimeType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FertilizerPlan',
      'cropKey': cropKey,
      'cropName': cropName,
      'language': language,
      'acres': acres,
      'ureaKgPerAcre': ureaKgPerAcre,
      'dapKgPerAcre': dapKgPerAcre,
      'potashKgPerAcre': potashKgPerAcre,
      'ureaKgTotal': ureaKgTotal,
      'dapKgTotal': dapKgTotal,
      'potashKgTotal': potashKgTotal,
      'notes': notes.toJson(),
      'replyText': replyText,
      if (audio != null) 'audio': audio?.toJson(),
      if (audioMimeType != null) 'audioMimeType': audioMimeType,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FertilizerPlan',
      'cropKey': cropKey,
      'cropName': cropName,
      'language': language,
      'acres': acres,
      'ureaKgPerAcre': ureaKgPerAcre,
      'dapKgPerAcre': dapKgPerAcre,
      'potashKgPerAcre': potashKgPerAcre,
      'ureaKgTotal': ureaKgTotal,
      'dapKgTotal': dapKgTotal,
      'potashKgTotal': potashKgTotal,
      'notes': notes.toJson(),
      'replyText': replyText,
      if (audio != null) 'audio': audio?.toJson(),
      if (audioMimeType != null) 'audioMimeType': audioMimeType,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FertilizerPlanImpl extends FertilizerPlan {
  _FertilizerPlanImpl({
    required String cropKey,
    required String cropName,
    required String language,
    required double acres,
    required double ureaKgPerAcre,
    required double dapKgPerAcre,
    required double potashKgPerAcre,
    required double ureaKgTotal,
    required double dapKgTotal,
    required double potashKgTotal,
    required List<String> notes,
    required String replyText,
    _idt.ByteData? audio,
    String? audioMimeType,
  }) : super._(
         cropKey: cropKey,
         cropName: cropName,
         language: language,
         acres: acres,
         ureaKgPerAcre: ureaKgPerAcre,
         dapKgPerAcre: dapKgPerAcre,
         potashKgPerAcre: potashKgPerAcre,
         ureaKgTotal: ureaKgTotal,
         dapKgTotal: dapKgTotal,
         potashKgTotal: potashKgTotal,
         notes: notes,
         replyText: replyText,
         audio: audio,
         audioMimeType: audioMimeType,
       );

  /// Returns a shallow copy of this [FertilizerPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FertilizerPlan copyWith({
    String? cropKey,
    String? cropName,
    String? language,
    double? acres,
    double? ureaKgPerAcre,
    double? dapKgPerAcre,
    double? potashKgPerAcre,
    double? ureaKgTotal,
    double? dapKgTotal,
    double? potashKgTotal,
    List<String>? notes,
    String? replyText,
    Object? audio = _Undefined,
    Object? audioMimeType = _Undefined,
  }) {
    return FertilizerPlan(
      cropKey: cropKey ?? this.cropKey,
      cropName: cropName ?? this.cropName,
      language: language ?? this.language,
      acres: acres ?? this.acres,
      ureaKgPerAcre: ureaKgPerAcre ?? this.ureaKgPerAcre,
      dapKgPerAcre: dapKgPerAcre ?? this.dapKgPerAcre,
      potashKgPerAcre: potashKgPerAcre ?? this.potashKgPerAcre,
      ureaKgTotal: ureaKgTotal ?? this.ureaKgTotal,
      dapKgTotal: dapKgTotal ?? this.dapKgTotal,
      potashKgTotal: potashKgTotal ?? this.potashKgTotal,
      notes: notes ?? this.notes.map((e0) => e0).toList(),
      replyText: replyText ?? this.replyText,
      audio: audio is _idt.ByteData? ? audio : this.audio?.clone(),
      audioMimeType: audioMimeType is String?
          ? audioMimeType
          : this.audioMimeType,
    );
  }
}
