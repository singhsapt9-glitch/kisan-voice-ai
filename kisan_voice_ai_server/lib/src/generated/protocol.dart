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
import 'package:kisan_voice_ai_server/src/generated/farmer_query.dart'
    as _izwav383;
import 'package:kisan_voice_ai_server/src/generated/ml_prediction.dart'
    as _i4517oq3;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iu4xdlhy.CropRecommendation>,
          _is.getType<_iwjkxut0.FarmerQuery>,
          _is.getType<_i91j6w6l.FertilizerPlan>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ia4tdf1r.MlPrediction>,
          _is.getType<_i0q1mt6p.SoilWeatherInput>,
          _is.getType<_iqze2rkw.VoiceReply>,
          _is.getType<_iu4xdlhy.CropRecommendation?>,
          _is.getType<_iwjkxut0.FarmerQuery?>,
          _is.getType<_i91j6w6l.FertilizerPlan?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ia4tdf1r.MlPrediction?>,
          _is.getType<_i0q1mt6p.SoilWeatherInput?>,
          _is.getType<_iqze2rkw.VoiceReply?>,
          _is.getType<List<String>>,
          _is.getType<List<_iu4xdlhy.CropRecommendation>>,
          _is.getType<List<_izwav383.FarmerQuery>>,
          _is.getType<List<_i4517oq3.MlPrediction>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'farmer_query',
      dartName: 'FarmerQuery',
      schema: 'public',
      module: 'kisan_voice_ai',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'deviceId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'nitrogen',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'phosphorus',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'potassium',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'temperature',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'rainfall',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'transcript',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'topCrop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recommendations',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:CropRecommendation>',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'farmer_query_device_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deviceId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_iu4xdlhy.CropRecommendation?>()) {
      return (data != null ? _iu4xdlhy.CropRecommendation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwjkxut0.FarmerQuery?>()) {
      return (data != null ? _iwjkxut0.FarmerQuery.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i91j6w6l.FertilizerPlan?>()) {
      return (data != null ? _i91j6w6l.FertilizerPlan.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ia4tdf1r.MlPrediction?>()) {
      return (data != null ? _ia4tdf1r.MlPrediction.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0q1mt6p.SoilWeatherInput?>()) {
      return (data != null ? _i0q1mt6p.SoilWeatherInput.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqze2rkw.VoiceReply?>()) {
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
    if (t == List<_izwav383.FarmerQuery>) {
      return (data as List)
              .map((e) => deserialize<_izwav383.FarmerQuery>(e))
              .toList()
          as T;
    }
    if (t == List<_i4517oq3.MlPrediction>) {
      return (data as List)
              .map((e) => deserialize<_i4517oq3.MlPrediction>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('kisan_voice_ai', this);
    _iacs.Protocol().registerHostProtocol('kisan_voice_ai', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iwjkxut0.FarmerQuery:
        return _iwjkxut0.FarmerQuery.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
