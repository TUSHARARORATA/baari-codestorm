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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_irkdcp2e.BaariException>,
          _isc.getType<_izrnod2h.QueueRoom>,
          _isc.getType<_ijz5na9g.QueueSnapshot>,
          _isc.getType<_io3ch4ho.RoomCreated>,
          _isc.getType<_itxx0pqj.Ticket>,
          _isc.getType<_ipinsfsc.WaitingEntry>,
          _isc.getType<_irkdcp2e.BaariException?>,
          _isc.getType<_izrnod2h.QueueRoom?>,
          _isc.getType<_ijz5na9g.QueueSnapshot?>,
          _isc.getType<_io3ch4ho.RoomCreated?>,
          _isc.getType<_itxx0pqj.Ticket?>,
          _isc.getType<_ipinsfsc.WaitingEntry?>,
          _isc.getType<List<_ipinsfsc.WaitingEntry>>,
        ],
        modules: const [],
        classNames: const [
          'BaariException',
          'QueueRoom',
          'QueueSnapshot',
          'RoomCreated',
          'Ticket',
          'WaitingEntry',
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
    if (t == _isc.getType<_irkdcp2e.BaariException?>()) {
      return (data != null ? _irkdcp2e.BaariException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izrnod2h.QueueRoom?>()) {
      return (data != null ? _izrnod2h.QueueRoom.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijz5na9g.QueueSnapshot?>()) {
      return (data != null ? _ijz5na9g.QueueSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_io3ch4ho.RoomCreated?>()) {
      return (data != null ? _io3ch4ho.RoomCreated.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itxx0pqj.Ticket?>()) {
      return (data != null ? _itxx0pqj.Ticket.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipinsfsc.WaitingEntry?>()) {
      return (data != null ? _ipinsfsc.WaitingEntry.fromJson(data) : null) as T;
    }
    if (t == List<_ipinsfsc.WaitingEntry>) {
      return (data as List)
              .map((e) => deserialize<_ipinsfsc.WaitingEntry>(e))
              .toList()
          as T;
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
    return super.deserializeByClassName(data);
  }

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
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
