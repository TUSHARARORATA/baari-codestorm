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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'queue/baari_exception.dart' as _irkdcp2e;
import 'queue/queue_room.dart' as _izrnod2h;
import 'queue/queue_snapshot.dart' as _ijz5na9g;
import 'queue/room_created.dart' as _io3ch4ho;
import 'queue/ticket.dart' as _itxx0pqj;
import 'queue/waiting_entry.dart' as _ipinsfsc;
export 'queue/baari_exception.dart';
export 'queue/queue_room.dart';
export 'queue/queue_snapshot.dart';
export 'queue/room_created.dart';
export 'queue/ticket.dart';
export 'queue/waiting_entry.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_irkdcp2e.BaariException>,
          _is.getType<_izrnod2h.QueueRoom>,
          _is.getType<_ijz5na9g.QueueSnapshot>,
          _is.getType<_io3ch4ho.RoomCreated>,
          _is.getType<_itxx0pqj.Ticket>,
          _is.getType<_ipinsfsc.WaitingEntry>,
          _is.getType<_irkdcp2e.BaariException?>,
          _is.getType<_izrnod2h.QueueRoom?>,
          _is.getType<_ijz5na9g.QueueSnapshot?>,
          _is.getType<_io3ch4ho.RoomCreated?>,
          _is.getType<_itxx0pqj.Ticket?>,
          _is.getType<_ipinsfsc.WaitingEntry?>,
          _is.getType<List<_ipinsfsc.WaitingEntry>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'BaariException',
          'QueueRoom',
          'QueueSnapshot',
          'RoomCreated',
          'Ticket',
          'WaitingEntry',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'queue_room',
      dartName: 'QueueRoom',
      schema: 'public',
      module: 'baari',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'staffKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nextNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'nowServing',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'avgServiceSeconds',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'isOpen',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'lastCalledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'queue_room_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ticket',
      dartName: 'Ticket',
      schema: 'public',
      module: 'baari',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'number',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'secret',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'calledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ticket_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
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

    if (t == _irkdcp2e.BaariException) {
      return _irkdcp2e.BaariException.fromJson(data) as T;
    }
    if (t == _izrnod2h.QueueRoom) {
      return _izrnod2h.QueueRoom.fromJson(data) as T;
    }
    if (t == _ijz5na9g.QueueSnapshot) {
      return _ijz5na9g.QueueSnapshot.fromJson(data) as T;
    }
    if (t == _io3ch4ho.RoomCreated) {
      return _io3ch4ho.RoomCreated.fromJson(data) as T;
    }
    if (t == _itxx0pqj.Ticket) {
      return _itxx0pqj.Ticket.fromJson(data) as T;
    }
    if (t == _ipinsfsc.WaitingEntry) {
      return _ipinsfsc.WaitingEntry.fromJson(data) as T;
    }
    if (t == _is.getType<_irkdcp2e.BaariException?>()) {
      return (data != null ? _irkdcp2e.BaariException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izrnod2h.QueueRoom?>()) {
      return (data != null ? _izrnod2h.QueueRoom.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijz5na9g.QueueSnapshot?>()) {
      return (data != null ? _ijz5na9g.QueueSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_io3ch4ho.RoomCreated?>()) {
      return (data != null ? _io3ch4ho.RoomCreated.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itxx0pqj.Ticket?>()) {
      return (data != null ? _itxx0pqj.Ticket.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipinsfsc.WaitingEntry?>()) {
      return (data != null ? _ipinsfsc.WaitingEntry.fromJson(data) : null) as T;
    }
    if (t == List<_ipinsfsc.WaitingEntry>) {
      return (data as List)
              .map((e) => deserialize<_ipinsfsc.WaitingEntry>(e))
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
      _irkdcp2e.BaariException => 'BaariException',
      _izrnod2h.QueueRoom => 'QueueRoom',
      _ijz5na9g.QueueSnapshot => 'QueueSnapshot',
      _io3ch4ho.RoomCreated => 'RoomCreated',
      _itxx0pqj.Ticket => 'Ticket',
      _ipinsfsc.WaitingEntry => 'WaitingEntry',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('baari.', '');
    }

    switch (data) {
      case _irkdcp2e.BaariException():
        return 'BaariException';
      case _izrnod2h.QueueRoom():
        return 'QueueRoom';
      case _ijz5na9g.QueueSnapshot():
        return 'QueueSnapshot';
      case _io3ch4ho.RoomCreated():
        return 'RoomCreated';
      case _itxx0pqj.Ticket():
        return 'Ticket';
      case _ipinsfsc.WaitingEntry():
        return 'WaitingEntry';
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
    if (dataClassName == 'BaariException') {
      return deserialize<_irkdcp2e.BaariException>(data['data']);
    }
    if (dataClassName == 'QueueRoom') {
      return deserialize<_izrnod2h.QueueRoom>(data['data']);
    }
    if (dataClassName == 'QueueSnapshot') {
      return deserialize<_ijz5na9g.QueueSnapshot>(data['data']);
    }
    if (dataClassName == 'RoomCreated') {
      return deserialize<_io3ch4ho.RoomCreated>(data['data']);
    }
    if (dataClassName == 'Ticket') {
      return deserialize<_itxx0pqj.Ticket>(data['data']);
    }
    if (dataClassName == 'WaitingEntry') {
      return deserialize<_ipinsfsc.WaitingEntry>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _izrnod2h.QueueRoom:
        return _izrnod2h.QueueRoom.t;
      case _itxx0pqj.Ticket:
        return _itxx0pqj.Ticket.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'baari';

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
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
