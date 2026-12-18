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
import 'dart:async' as _ida;
import 'package:kisan_voice_ai_server/src/generated/protocol.dart' as _imgc3ura;
import 'package:serverpod/serverpod.dart' as _is;
import 'crop_recommendation.dart' as _iu4xdlhy;

abstract class FarmerQuery
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      createdAt: _is.DateTimeJsonExtension.fromJson(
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
      recommendations: _imgc3ura.Protocol()
          .deserialize<List<_iu4xdlhy.CropRecommendation>>(
            jsonSerialization['recommendations'],
          ),
    );
  }

  static final t = FarmerQueryTable();

  static const db = FarmerQueryRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FarmerQuery]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static FarmerQueryInclude include() {
    return FarmerQueryInclude._();
  }

  static FarmerQueryIncludeList includeList({
    _is.WhereExpressionBuilder<FarmerQueryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FarmerQueryTable>? orderBy,
    _is.OrderByListBuilder<FarmerQueryTable>? orderByList,
    FarmerQueryInclude? include,
  }) {
    return FarmerQueryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FarmerQuery.t),
      orderByList: orderByList?.call(FarmerQuery.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class FarmerQueryUpdateTable extends _is.UpdateTable<FarmerQueryTable> {
  FarmerQueryUpdateTable(super.table);

  _is.ColumnValue<String, String> deviceId(String value) => _is.ColumnValue(
    table.deviceId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<double, double> latitude(double? value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double? value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<double, double> nitrogen(double value) => _is.ColumnValue(
    table.nitrogen,
    value,
  );

  _is.ColumnValue<double, double> phosphorus(double value) => _is.ColumnValue(
    table.phosphorus,
    value,
  );

  _is.ColumnValue<double, double> potassium(double value) => _is.ColumnValue(
    table.potassium,
    value,
  );

  _is.ColumnValue<double, double> temperature(double value) => _is.ColumnValue(
    table.temperature,
    value,
  );

  _is.ColumnValue<double, double> rainfall(double value) => _is.ColumnValue(
    table.rainfall,
    value,
  );

  _is.ColumnValue<String, String> transcript(String? value) => _is.ColumnValue(
    table.transcript,
    value,
  );

  _is.ColumnValue<String, String> topCrop(String value) => _is.ColumnValue(
    table.topCrop,
    value,
  );

  _is.ColumnValue<
    List<_iu4xdlhy.CropRecommendation>,
    List<_iu4xdlhy.CropRecommendation>
  >
  recommendations(List<_iu4xdlhy.CropRecommendation> value) => _is.ColumnValue(
    table.recommendations,
    value,
  );
}

class FarmerQueryTable extends _is.Table<int?> {
  FarmerQueryTable({super.tableRelation}) : super(tableName: 'farmer_query') {
    updateTable = FarmerQueryUpdateTable(this);
    deviceId = _is.ColumnString(
      'deviceId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    nitrogen = _is.ColumnDouble(
      'nitrogen',
      this,
    );
    phosphorus = _is.ColumnDouble(
      'phosphorus',
      this,
    );
    potassium = _is.ColumnDouble(
      'potassium',
      this,
    );
    temperature = _is.ColumnDouble(
      'temperature',
      this,
    );
    rainfall = _is.ColumnDouble(
      'rainfall',
      this,
    );
    transcript = _is.ColumnString(
      'transcript',
      this,
    );
    topCrop = _is.ColumnString(
      'topCrop',
      this,
    );
    recommendations =
        _is.ColumnSerializable<List<_iu4xdlhy.CropRecommendation>>(
          'recommendations',
          this,
        );
  }

  late final FarmerQueryUpdateTable updateTable;

  late final _is.ColumnString deviceId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnString language;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnDouble nitrogen;

  late final _is.ColumnDouble phosphorus;

  late final _is.ColumnDouble potassium;

  late final _is.ColumnDouble temperature;

  late final _is.ColumnDouble rainfall;

  late final _is.ColumnString transcript;

  late final _is.ColumnString topCrop;

  late final _is.ColumnSerializable<List<_iu4xdlhy.CropRecommendation>>
  recommendations;

  @override
  List<_is.Column> get columns => [
    id,
    deviceId,
    createdAt,
    language,
    latitude,
    longitude,
    nitrogen,
    phosphorus,
    potassium,
    temperature,
    rainfall,
    transcript,
    topCrop,
    recommendations,
  ];
}

class FarmerQueryInclude extends _is.IncludeObject {
  FarmerQueryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FarmerQuery.t;
}

class FarmerQueryIncludeList extends _is.IncludeList {
  FarmerQueryIncludeList._({
    _is.WhereExpressionBuilder<FarmerQueryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FarmerQuery.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FarmerQuery.t;
}

class FarmerQueryRepository {
  const FarmerQueryRepository._();

  /// Returns a list of [FarmerQuery]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<FarmerQuery>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FarmerQueryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FarmerQueryTable>? orderBy,
    _is.OrderByListBuilder<FarmerQueryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FarmerQuery>(
      where: where?.call(FarmerQuery.t),
      orderBy: orderBy?.call(FarmerQuery.t),
      orderByList: orderByList?.call(FarmerQuery.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FarmerQuery]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `FarmerQuery.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<FarmerQuery>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FarmerQueryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FarmerQueryTable>? orderBy,
    _is.OrderByListBuilder<FarmerQueryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FarmerQuery>(
      where: where?.call(FarmerQuery.t),
      orderBy: orderBy?.call(FarmerQuery.t),
      orderByList: orderByList?.call(FarmerQuery.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FarmerQuery] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<FarmerQuery?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FarmerQueryTable>? where,
    int? offset,
    _is.OrderByBuilder<FarmerQueryTable>? orderBy,
    _is.OrderByListBuilder<FarmerQueryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FarmerQuery>(
      where: where?.call(FarmerQuery.t),
      orderBy: orderBy?.call(FarmerQuery.t),
      orderByList: orderByList?.call(FarmerQuery.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FarmerQuery] by its [id] or null if no such row exists.
  Future<FarmerQuery?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FarmerQuery>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FarmerQuery]s in the list and returns the inserted rows.
  ///
  /// The returned [FarmerQuery]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FarmerQuery>> insert(
    _is.DatabaseSession session,
    List<FarmerQuery> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FarmerQuery>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FarmerQuery] and returns the inserted row.
  ///
  /// The returned [FarmerQuery] will have its `id` field set.
  Future<FarmerQuery> insertRow(
    _is.DatabaseSession session,
    FarmerQuery row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FarmerQuery>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FarmerQuery]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [FarmerQuery]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FarmerQuery>> upsert(
    _is.DatabaseSession session,
    List<FarmerQuery> rows, {
    required _is.ColumnSelections<FarmerQueryTable> conflictColumns,
    _is.ColumnSelections<FarmerQueryTable>? updateColumns,
    _is.WhereExpressionBuilder<FarmerQueryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FarmerQuery>(
      rows,
      conflictColumns: conflictColumns(FarmerQuery.t),
      updateColumns: updateColumns?.call(FarmerQuery.t),
      updateWhere: updateWhere?.call(FarmerQuery.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FarmerQuery] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [FarmerQuery] will have its `id` field set.
  Future<FarmerQuery?> upsertRow(
    _is.DatabaseSession session,
    FarmerQuery row, {
    required _is.ColumnSelections<FarmerQueryTable> conflictColumns,
    _is.ColumnSelections<FarmerQueryTable>? updateColumns,
    _is.WhereExpressionBuilder<FarmerQueryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FarmerQuery>(
      row,
      conflictColumns: conflictColumns(FarmerQuery.t),
      updateColumns: updateColumns?.call(FarmerQuery.t),
      updateWhere: updateWhere?.call(FarmerQuery.t),
      transaction: transaction,
    );
  }

  /// Updates all [FarmerQuery]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FarmerQuery>> update(
    _is.DatabaseSession session,
    List<FarmerQuery> rows, {
    _is.ColumnSelections<FarmerQueryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FarmerQuery>(
      rows,
      columns: columns?.call(FarmerQuery.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FarmerQuery]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FarmerQuery> updateRow(
    _is.DatabaseSession session,
    FarmerQuery row, {
    _is.ColumnSelections<FarmerQueryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FarmerQuery>(
      row,
      columns: columns?.call(FarmerQuery.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FarmerQuery] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FarmerQuery?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FarmerQueryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FarmerQuery>(
      id,
      columnValues: columnValues(FarmerQuery.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FarmerQuery]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FarmerQuery>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FarmerQueryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FarmerQueryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FarmerQueryTable>? orderBy,
    _is.OrderByListBuilder<FarmerQueryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FarmerQuery>(
      columnValues: columnValues(FarmerQuery.t.updateTable),
      where: where(FarmerQuery.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FarmerQuery.t),
      orderByList: orderByList?.call(FarmerQuery.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FarmerQuery]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FarmerQuery>> delete(
    _is.DatabaseSession session,
    List<FarmerQuery> rows, {
    _is.OrderByBuilder<FarmerQueryTable>? orderBy,
    _is.OrderByListBuilder<FarmerQueryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FarmerQuery>(
      rows,
      orderBy: orderBy?.call(FarmerQuery.t),
      orderByList: orderByList?.call(FarmerQuery.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FarmerQuery].
  Future<FarmerQuery> deleteRow(
    _is.DatabaseSession session,
    FarmerQuery row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FarmerQuery>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FarmerQuery>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FarmerQueryTable> where,
    _is.OrderByBuilder<FarmerQueryTable>? orderBy,
    _is.OrderByListBuilder<FarmerQueryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FarmerQuery>(
      where: where(FarmerQuery.t),
      orderBy: orderBy?.call(FarmerQuery.t),
      orderByList: orderByList?.call(FarmerQuery.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FarmerQueryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FarmerQuery>(
      where: where?.call(FarmerQuery.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FarmerQuery] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FarmerQueryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FarmerQuery>(
      where: where(FarmerQuery.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
