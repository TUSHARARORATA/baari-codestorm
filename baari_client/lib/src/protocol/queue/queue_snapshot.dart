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
import 'package:baari_client/src/protocol/protocol.dart' as _ikhm1bv1;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../queue/waiting_entry.dart' as _i9tceyki;

/// What every watcher of a room sees. Never contains staff keys or ticket secrets.
abstract class QueueSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QueueSnapshot._({
    required this.code,
    required this.name,
    required this.isOpen,
    required this.nowServing,
    this.nowServingName,
    required this.waiting,
    required this.avgServiceSeconds,
    required this.servedToday,
    required this.updatedAt,
  });

  factory QueueSnapshot({
    required String code,
    required String name,
    required bool isOpen,
    required int nowServing,
    String? nowServingName,
    required List<_i9tceyki.WaitingEntry> waiting,
    required double avgServiceSeconds,
    required int servedToday,
    required DateTime updatedAt,
  }) = _QueueSnapshotImpl;

  factory QueueSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueSnapshot(
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      isOpen: _isc.BoolJsonExtension.fromJson(jsonSerialization['isOpen']),
      nowServing: jsonSerialization['nowServing'] as int,
      nowServingName: jsonSerialization['nowServingName'] as String?,
      waiting: _ikhm1bv1.Protocol().deserialize<List<_i9tceyki.WaitingEntry>>(
        jsonSerialization['waiting'],
      ),
      avgServiceSeconds: (jsonSerialization['avgServiceSeconds'] as num)
          .toDouble(),
      servedToday: jsonSerialization['servedToday'] as int,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  String code;

  String name;

  bool isOpen;

  int nowServing;

  String? nowServingName;

  List<_i9tceyki.WaitingEntry> waiting;

  double avgServiceSeconds;

  int servedToday;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QueueSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QueueSnapshot copyWith({
    String? code,
    String? name,
    bool? isOpen,
    int? nowServing,
    String? nowServingName,
    List<_i9tceyki.WaitingEntry>? waiting,
    double? avgServiceSeconds,
    int? servedToday,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueSnapshot',
      'code': code,
      'name': name,
      'isOpen': isOpen,
      'nowServing': nowServing,
      if (nowServingName != null) 'nowServingName': nowServingName,
      'waiting': waiting.toJson(valueToJson: (v) => v.toJson()),
      'avgServiceSeconds': avgServiceSeconds,
      'servedToday': servedToday,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueSnapshot',
      'code': code,
      'name': name,
      'isOpen': isOpen,
      'nowServing': nowServing,
      if (nowServingName != null) 'nowServingName': nowServingName,
      'waiting': waiting.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'avgServiceSeconds': avgServiceSeconds,
      'servedToday': servedToday,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueSnapshotImpl extends QueueSnapshot {
  _QueueSnapshotImpl({
    required String code,
    required String name,
    required bool isOpen,
    required int nowServing,
    String? nowServingName,
    required List<_i9tceyki.WaitingEntry> waiting,
    required double avgServiceSeconds,
    required int servedToday,
    required DateTime updatedAt,
  }) : super._(
         code: code,
         name: name,
         isOpen: isOpen,
         nowServing: nowServing,
         nowServingName: nowServingName,
         waiting: waiting,
         avgServiceSeconds: avgServiceSeconds,
         servedToday: servedToday,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QueueSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QueueSnapshot copyWith({
    String? code,
    String? name,
    bool? isOpen,
    int? nowServing,
    Object? nowServingName = _Undefined,
    List<_i9tceyki.WaitingEntry>? waiting,
    double? avgServiceSeconds,
    int? servedToday,
    DateTime? updatedAt,
  }) {
    return QueueSnapshot(
      code: code ?? this.code,
      name: name ?? this.name,
      isOpen: isOpen ?? this.isOpen,
      nowServing: nowServing ?? this.nowServing,
      nowServingName: nowServingName is String?
          ? nowServingName
          : this.nowServingName,
      waiting: waiting ?? this.waiting.map((e0) => e0.copyWith()).toList(),
      avgServiceSeconds: avgServiceSeconds ?? this.avgServiceSeconds,
      servedToday: servedToday ?? this.servedToday,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
