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

/// A live queue, e.g. a clinic counter or a college fee office.
abstract class QueueRoom
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QueueRoom._({
    this.id,
    required this.code,
    required this.name,
    required this.staffKey,
    required this.nextNumber,
    required this.nowServing,
    required this.avgServiceSeconds,
    required this.isOpen,
    required this.createdAt,
    this.lastCalledAt,
  });

  factory QueueRoom({
    int? id,
    required String code,
    required String name,
    required String staffKey,
    required int nextNumber,
    required int nowServing,
    required double avgServiceSeconds,
    required bool isOpen,
    required DateTime createdAt,
    DateTime? lastCalledAt,
  }) = _QueueRoomImpl;

  factory QueueRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueRoom(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      staffKey: jsonSerialization['staffKey'] as String,
      nextNumber: jsonSerialization['nextNumber'] as int,
      nowServing: jsonSerialization['nowServing'] as int,
      avgServiceSeconds: (jsonSerialization['avgServiceSeconds'] as num)
          .toDouble(),
      isOpen: _isc.BoolJsonExtension.fromJson(jsonSerialization['isOpen']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      lastCalledAt: jsonSerialization['lastCalledAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastCalledAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Short public code people type or scan to join (e.g. K7P2QX).
  String code;

  String name;

  /// Secret given only to the staff who created the room.
  String staffKey;

  int nextNumber;

  int nowServing;

  /// Rolling average of seconds spent per person, used for wait estimates.
  double avgServiceSeconds;

  bool isOpen;

  DateTime createdAt;

  DateTime? lastCalledAt;

  /// Returns a shallow copy of this [QueueRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QueueRoom copyWith({
    int? id,
    String? code,
    String? name,
    String? staffKey,
    int? nextNumber,
    int? nowServing,
    double? avgServiceSeconds,
    bool? isOpen,
    DateTime? createdAt,
    DateTime? lastCalledAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueRoom',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'staffKey': staffKey,
      'nextNumber': nextNumber,
      'nowServing': nowServing,
      'avgServiceSeconds': avgServiceSeconds,
      'isOpen': isOpen,
      'createdAt': createdAt.toJson(),
      if (lastCalledAt != null) 'lastCalledAt': lastCalledAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueRoom',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'staffKey': staffKey,
      'nextNumber': nextNumber,
      'nowServing': nowServing,
      'avgServiceSeconds': avgServiceSeconds,
      'isOpen': isOpen,
      'createdAt': createdAt.toJson(),
      if (lastCalledAt != null) 'lastCalledAt': lastCalledAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueRoomImpl extends QueueRoom {
  _QueueRoomImpl({
    int? id,
    required String code,
    required String name,
    required String staffKey,
    required int nextNumber,
    required int nowServing,
    required double avgServiceSeconds,
    required bool isOpen,
    required DateTime createdAt,
    DateTime? lastCalledAt,
  }) : super._(
         id: id,
         code: code,
         name: name,
         staffKey: staffKey,
         nextNumber: nextNumber,
         nowServing: nowServing,
         avgServiceSeconds: avgServiceSeconds,
         isOpen: isOpen,
         createdAt: createdAt,
         lastCalledAt: lastCalledAt,
       );

  /// Returns a shallow copy of this [QueueRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QueueRoom copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    String? staffKey,
    int? nextNumber,
    int? nowServing,
    double? avgServiceSeconds,
    bool? isOpen,
    DateTime? createdAt,
    DateTime? lastCalledAt = const _isc.$UndefinedDateTime(),
  }) {
    return QueueRoom(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      staffKey: staffKey ?? this.staffKey,
      nextNumber: nextNumber ?? this.nextNumber,
      nowServing: nowServing ?? this.nowServing,
      avgServiceSeconds: avgServiceSeconds ?? this.avgServiceSeconds,
      isOpen: isOpen ?? this.isOpen,
      createdAt: createdAt ?? this.createdAt,
      lastCalledAt: lastCalledAt is _isc.UndefinedSentinel
          ? this.lastCalledAt
          : lastCalledAt,
    );
  }
}
