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
import 'package:serverpod/serverpod.dart' as _is;

/// One person's place in a queue.
abstract class Ticket implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Ticket._({
    this.id,
    required this.roomId,
    required this.number,
    required this.name,
    required this.status,
    required this.secret,
    required this.joinedAt,
    this.calledAt,
  });

  factory Ticket({
    int? id,
    required int roomId,
    required int number,
    required String name,
    required String status,
    required String secret,
    required DateTime joinedAt,
    DateTime? calledAt,
  }) = _TicketImpl;

  factory Ticket.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ticket(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      number: jsonSerialization['number'] as int,
      name: jsonSerialization['name'] as String,
      status: jsonSerialization['status'] as String,
      secret: jsonSerialization['secret'] as String,
      joinedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
      calledAt: jsonSerialization['calledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['calledAt']),
    );
  }

  static final t = TicketTable();

  static const db = TicketRepository._();

  @override
  int? id;

  int roomId;

  int number;

  String name;

  /// waiting, called, served, skipped or left
  String status;

  /// Lets the holder leave the queue without an account.
  String secret;

  DateTime joinedAt;

  DateTime? calledAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Ticket]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Ticket copyWith({
    int? id,
    int? roomId,
    int? number,
    String? name,
    String? status,
    String? secret,
    DateTime? joinedAt,
    DateTime? calledAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ticket',
      if (id != null) 'id': id,
      'roomId': roomId,
      'number': number,
      'name': name,
      'status': status,
      'secret': secret,
      'joinedAt': joinedAt.toJson(),
      if (calledAt != null) 'calledAt': calledAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ticket',
      if (id != null) 'id': id,
      'roomId': roomId,
      'number': number,
      'name': name,
      'status': status,
      'secret': secret,
      'joinedAt': joinedAt.toJson(),
      if (calledAt != null) 'calledAt': calledAt?.toJson(),
    };
  }

  static TicketInclude include() {
    return TicketInclude._();
  }

  static TicketIncludeList includeList({
    _is.WhereExpressionBuilder<TicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketTable>? orderBy,
    _is.OrderByListBuilder<TicketTable>? orderByList,
    TicketInclude? include,
  }) {
    return TicketIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ticket.t),
      orderByList: orderByList?.call(Ticket.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TicketImpl extends Ticket {
  _TicketImpl({
    int? id,
    required int roomId,
    required int number,
    required String name,
    required String status,
    required String secret,
    required DateTime joinedAt,
    DateTime? calledAt,
  }) : super._(
         id: id,
         roomId: roomId,
         number: number,
         name: name,
         status: status,
         secret: secret,
         joinedAt: joinedAt,
         calledAt: calledAt,
       );

  /// Returns a shallow copy of this [Ticket]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Ticket copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? number,
    String? name,
    String? status,
    String? secret,
    DateTime? joinedAt,
    DateTime? calledAt = const _is.$UndefinedDateTime(),
  }) {
    return Ticket(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      number: number ?? this.number,
      name: name ?? this.name,
      status: status ?? this.status,
      secret: secret ?? this.secret,
      joinedAt: joinedAt ?? this.joinedAt,
      calledAt: calledAt is _is.UndefinedSentinel ? this.calledAt : calledAt,
    );
  }
}

class TicketUpdateTable extends _is.UpdateTable<TicketTable> {
  TicketUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> number(int value) => _is.ColumnValue(
    table.number,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> secret(String value) => _is.ColumnValue(
    table.secret,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> calledAt(DateTime? value) =>
      _is.ColumnValue(
        table.calledAt,
        value,
      );
}

class TicketTable extends _is.Table<int?> {
  TicketTable({super.tableRelation}) : super(tableName: 'ticket') {
    updateTable = TicketUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    number = _is.ColumnInt(
      'number',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    secret = _is.ColumnString(
      'secret',
      this,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
    );
    calledAt = _is.ColumnDateTime(
      'calledAt',
      this,
    );
  }

  late final TicketUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt number;

  late final _is.ColumnString name;

  /// waiting, called, served, skipped or left
  late final _is.ColumnString status;

  /// Lets the holder leave the queue without an account.
  late final _is.ColumnString secret;

  late final _is.ColumnDateTime joinedAt;

  late final _is.ColumnDateTime calledAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    number,
    name,
    status,
    secret,
    joinedAt,
    calledAt,
  ];
}

class TicketInclude extends _is.IncludeObject {
  TicketInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Ticket.t;
}

class TicketIncludeList extends _is.IncludeList {
  TicketIncludeList._({
    _is.WhereExpressionBuilder<TicketTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Ticket.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Ticket.t;
}

class TicketRepository {
  const TicketRepository._();

  /// Returns a list of [Ticket]s matching the given query parameters.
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
  Future<List<Ticket>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketTable>? orderBy,
    _is.OrderByListBuilder<TicketTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Ticket>(
      where: where?.call(Ticket.t),
      orderBy: orderBy?.call(Ticket.t),
      orderByList: orderByList?.call(Ticket.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Ticket]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Ticket.t`.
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
  _ida.Stream<List<Ticket>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketTable>? orderBy,
    _is.OrderByListBuilder<TicketTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Ticket>(
      where: where?.call(Ticket.t),
      orderBy: orderBy?.call(Ticket.t),
      orderByList: orderByList?.call(Ticket.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Ticket] matching the given query parameters.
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
  Future<Ticket?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketTable>? where,
    int? offset,
    _is.OrderByBuilder<TicketTable>? orderBy,
    _is.OrderByListBuilder<TicketTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Ticket>(
      where: where?.call(Ticket.t),
      orderBy: orderBy?.call(Ticket.t),
      orderByList: orderByList?.call(Ticket.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Ticket] by its [id] or null if no such row exists.
  Future<Ticket?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Ticket>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Ticket]s in the list and returns the inserted rows.
  ///
  /// The returned [Ticket]s will have their `id` fields set.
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
  Future<List<Ticket>> insert(
    _is.DatabaseSession session,
    List<Ticket> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Ticket>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Ticket] and returns the inserted row.
  ///
  /// The returned [Ticket] will have its `id` field set.
  Future<Ticket> insertRow(
    _is.DatabaseSession session,
    Ticket row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Ticket>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Ticket]s in the list and returns the resulting rows.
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
  /// The returned [Ticket]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ticket>> upsert(
    _is.DatabaseSession session,
    List<Ticket> rows, {
    required _is.ColumnSelections<TicketTable> conflictColumns,
    _is.ColumnSelections<TicketTable>? updateColumns,
    _is.WhereExpressionBuilder<TicketTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Ticket>(
      rows,
      conflictColumns: conflictColumns(Ticket.t),
      updateColumns: updateColumns?.call(Ticket.t),
      updateWhere: updateWhere?.call(Ticket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Ticket] and returns the resulting row.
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
  /// The returned [Ticket] will have its `id` field set.
  Future<Ticket?> upsertRow(
    _is.DatabaseSession session,
    Ticket row, {
    required _is.ColumnSelections<TicketTable> conflictColumns,
    _is.ColumnSelections<TicketTable>? updateColumns,
    _is.WhereExpressionBuilder<TicketTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Ticket>(
      row,
      conflictColumns: conflictColumns(Ticket.t),
      updateColumns: updateColumns?.call(Ticket.t),
      updateWhere: updateWhere?.call(Ticket.t),
      transaction: transaction,
    );
  }

  /// Updates all [Ticket]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ticket>> update(
    _is.DatabaseSession session,
    List<Ticket> rows, {
    _is.ColumnSelections<TicketTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Ticket>(
      rows,
      columns: columns?.call(Ticket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Ticket]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Ticket> updateRow(
    _is.DatabaseSession session,
    Ticket row, {
    _is.ColumnSelections<TicketTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Ticket>(
      row,
      columns: columns?.call(Ticket.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ticket] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Ticket?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TicketUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Ticket>(
      id,
      columnValues: columnValues(Ticket.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Ticket]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Ticket>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TicketUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TicketTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketTable>? orderBy,
    _is.OrderByListBuilder<TicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Ticket>(
      columnValues: columnValues(Ticket.t.updateTable),
      where: where(Ticket.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ticket.t),
      orderByList: orderByList?.call(Ticket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Ticket]s in the list and returns the deleted rows.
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
  Future<List<Ticket>> delete(
    _is.DatabaseSession session,
    List<Ticket> rows, {
    _is.OrderByBuilder<TicketTable>? orderBy,
    _is.OrderByListBuilder<TicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Ticket>(
      rows,
      orderBy: orderBy?.call(Ticket.t),
      orderByList: orderByList?.call(Ticket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Ticket].
  Future<Ticket> deleteRow(
    _is.DatabaseSession session,
    Ticket row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Ticket>(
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
  Future<List<Ticket>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TicketTable> where,
    _is.OrderByBuilder<TicketTable>? orderBy,
    _is.OrderByListBuilder<TicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Ticket>(
      where: where(Ticket.t),
      orderBy: orderBy?.call(Ticket.t),
      orderByList: orderByList?.call(Ticket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Ticket>(
      where: where?.call(Ticket.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Ticket] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TicketTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Ticket>(
      where: where(Ticket.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
