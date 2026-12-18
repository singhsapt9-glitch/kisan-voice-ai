/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:kisan_voice_ai_client/src/protocol/farmer_query.dart'
    as _ieubvhx9;
import 'package:kisan_voice_ai_client/src/protocol/ml_prediction.dart'
    as _ifpdhk4c;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'crop_recommendation.dart' as _iu4xdlhy;
import 'farmer_query.dart' as _iwjkxut0;
import 'fertilizer_plan.dart' as _i91j6w6l;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'ml_prediction.dart' as _ia4tdf1r;
import 'soil_weather_input.dart' as _i0q1mt6p;
import 'voice_reply.dart' as _iqze2rkw;
export 'crop_recommendation.dart';
export 'farmer_query.dart';
export 'fertilizer_plan.dart';
export 'greetings/greeting.dart';
export 'ml_prediction.dart';
export 'soil_weather_input.dart';
export 'voice_reply.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iu4xdlhy.CropRecommendation>,
          _isc.getType<_iwjkxut0.FarmerQuery>,
          _isc.getType<_i91j6w6l.FertilizerPlan>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ia4tdf1r.MlPrediction>,
          _isc.getType<_i0q1mt6p.SoilWeatherInput>,
          _isc.getType<_iqze2rkw.VoiceReply>,
          _isc.getType<_iu4xdlhy.CropRecommendation?>,
          _isc.getType<_iwjkxut0.FarmerQuery?>,
          _isc.getType<_i91j6w6l.FertilizerPlan?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ia4tdf1r.MlPrediction?>,
          _isc.getType<_i0q1mt6p.SoilWeatherInput?>,
          _isc.getType<_iqze2rkw.VoiceReply?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_iu4xdlhy.CropRecommendation>>,
          _isc.getType<List<_ieubvhx9.FarmerQuery>>,
          _isc.getType<List<_ifpdhk4c.MlPrediction>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'CropRecommendation',
          'FarmerQuery',
          'FertilizerPlan',
          'Greeting',
          'MlPrediction',
          'SoilWeatherInput',
          'VoiceReply',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iu4xdlhy.CropRecommendation) {
      return _iu4xdlhy.CropRecommendation.fromJson(data) as T;
    }
    if (t == _iwjkxut0.FarmerQuery) {
      return _iwjkxut0.FarmerQuery.fromJson(data) as T;
    }
    if (t == _i91j6w6l.FertilizerPlan) {
      return _i91j6w6l.FertilizerPlan.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ia4tdf1r.MlPrediction) {
      return _ia4tdf1r.MlPrediction.fromJson(data) as T;
    }
    if (t == _i0q1mt6p.SoilWeatherInput) {
      return _i0q1mt6p.SoilWeatherInput.fromJson(data) as T;
    }
    if (t == _iqze2rkw.VoiceReply) {
      return _iqze2rkw.VoiceReply.fromJson(data) as T;
    }
    if (t == _isc.getType<_iu4xdlhy.CropRecommendation?>()) {
      return (data != null ? _iu4xdlhy.CropRecommendation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwjkxut0.FarmerQuery?>()) {
      return (data != null ? _iwjkxut0.FarmerQuery.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i91j6w6l.FertilizerPlan?>()) {
      return (data != null ? _i91j6w6l.FertilizerPlan.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ia4tdf1r.MlPrediction?>()) {
      return (data != null ? _ia4tdf1r.MlPrediction.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0q1mt6p.SoilWeatherInput?>()) {
      return (data != null ? _i0q1mt6p.SoilWeatherInput.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqze2rkw.VoiceReply?>()) {
      return (data != null ? _iqze2rkw.VoiceReply.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iu4xdlhy.CropRecommendation>) {
      return (data as List)
              .map((e) => deserialize<_iu4xdlhy.CropRecommendation>(e))
              .toList()
          as T;
    }
    if (t == List<_ieubvhx9.FarmerQuery>) {
      return (data as List)
              .map((e) => deserialize<_ieubvhx9.FarmerQuery>(e))
              .toList()
          as T;
    }
    if (t == List<_ifpdhk4c.MlPrediction>) {
      return (data as List)
              .map((e) => deserialize<_ifpdhk4c.MlPrediction>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iu4xdlhy.CropRecommendation => 'CropRecommendation',
      _iwjkxut0.FarmerQuery => 'FarmerQuery',
      _i91j6w6l.FertilizerPlan => 'FertilizerPlan',
      _izw8z7ou.Greeting => 'Greeting',
      _ia4tdf1r.MlPrediction => 'MlPrediction',
      _i0q1mt6p.SoilWeatherInput => 'SoilWeatherInput',
      _iqze2rkw.VoiceReply => 'VoiceReply',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'kisan_voice_ai.',
        '',
      );
    }

    switch (data) {
      case _iu4xdlhy.CropRecommendation():
        return 'CropRecommendation';
      case _iwjkxut0.FarmerQuery():
        return 'FarmerQuery';
      case _i91j6w6l.FertilizerPlan():
        return 'FertilizerPlan';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ia4tdf1r.MlPrediction():
        return 'MlPrediction';
      case _i0q1mt6p.SoilWeatherInput():
        return 'SoilWeatherInput';
      case _iqze2rkw.VoiceReply():
        return 'VoiceReply';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CropRecommendation') {
      return deserialize<_iu4xdlhy.CropRecommendation>(data['data']);
    }
    if (dataClassName == 'FarmerQuery') {
      return deserialize<_iwjkxut0.FarmerQuery>(data['data']);
    }
    if (dataClassName == 'FertilizerPlan') {
      return deserialize<_i91j6w6l.FertilizerPlan>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'MlPrediction') {
      return deserialize<_ia4tdf1r.MlPrediction>(data['data']);
    }
    if (dataClassName == 'SoilWeatherInput') {
      return deserialize<_i0q1mt6p.SoilWeatherInput>(data['data']);
    }
    if (dataClassName == 'VoiceReply') {
      return deserialize<_iqze2rkw.VoiceReply>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('kisan_voice_ai', this);
    _iacc.Protocol().registerHostProtocol('kisan_voice_ai', this);
  }

  @override
  String getModuleName() => 'kisan_voice_ai';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
