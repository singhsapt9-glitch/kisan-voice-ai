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
import 'farmer_query.dart' as _iwjkxut0;

abstract class VoiceReply
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VoiceReply._({
    required this.transcript,
    required this.replyText,
    this.audio,
    this.audioMimeType,
    required this.query,
  });

  factory VoiceReply({
    required String transcript,
    required String replyText,
    _idt.ByteData? audio,
    String? audioMimeType,
    required _iwjkxut0.FarmerQuery query,
  }) = _VoiceReplyImpl;

  factory VoiceReply.fromJson(Map<String, dynamic> jsonSerialization) {
    return VoiceReply(
      transcript: jsonSerialization['transcript'] as String,
      replyText: jsonSerialization['replyText'] as String,
      audio: jsonSerialization['audio'] == null
          ? null
          : _isc.ByteDataJsonExtension.fromJson(jsonSerialization['audio']),
      audioMimeType: jsonSerialization['audioMimeType'] as String?,
      query: _iigmv69k.Protocol().deserialize<_iwjkxut0.FarmerQuery>(
        jsonSerialization['query'],
      ),
    );
  }

  String transcript;

  String replyText;

  _idt.ByteData? audio;

  String? audioMimeType;

  _iwjkxut0.FarmerQuery query;

  /// Returns a shallow copy of this [VoiceReply]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VoiceReply copyWith({
    String? transcript,
    String? replyText,
    _idt.ByteData? audio,
    String? audioMimeType,
    _iwjkxut0.FarmerQuery? query,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceReply',
      'transcript': transcript,
      'replyText': replyText,
      if (audio != null) 'audio': audio?.toJson(),
      if (audioMimeType != null) 'audioMimeType': audioMimeType,
      'query': query.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceReply',
      'transcript': transcript,
      'replyText': replyText,
      if (audio != null) 'audio': audio?.toJson(),
      if (audioMimeType != null) 'audioMimeType': audioMimeType,
      'query': query.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VoiceReplyImpl extends VoiceReply {
  _VoiceReplyImpl({
    required String transcript,
    required String replyText,
    _idt.ByteData? audio,
    String? audioMimeType,
    required _iwjkxut0.FarmerQuery query,
  }) : super._(
         transcript: transcript,
         replyText: replyText,
         audio: audio,
         audioMimeType: audioMimeType,
         query: query,
       );

  /// Returns a shallow copy of this [VoiceReply]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VoiceReply copyWith({
    String? transcript,
    String? replyText,
    Object? audio = _Undefined,
    Object? audioMimeType = _Undefined,
    _iwjkxut0.FarmerQuery? query,
  }) {
    return VoiceReply(
      transcript: transcript ?? this.transcript,
      replyText: replyText ?? this.replyText,
      audio: audio is _idt.ByteData? ? audio : this.audio?.clone(),
      audioMimeType: audioMimeType is String?
          ? audioMimeType
          : this.audioMimeType,
      query: query ?? this.query.copyWith(),
    );
  }
}
