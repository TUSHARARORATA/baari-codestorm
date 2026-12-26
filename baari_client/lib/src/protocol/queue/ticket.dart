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

/// One person's place in a queue.
abstract class Ticket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      joinedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
      calledAt: jsonSerialization['calledAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['calledAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Ticket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Ticket copyWith({
    int? id,
    int? roomId,
    int? number,
    String? name,
    String? status,
    String? secret,
    DateTime? joinedAt,
    DateTime? calledAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
  @override
  Ticket copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? number,
    String? name,
    String? status,
    String? secret,
    DateTime? joinedAt,
    DateTime? calledAt = const _isc.$UndefinedDateTime(),
  }) {
    return Ticket(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      number: number ?? this.number,
      name: name ?? this.name,
      status: status ?? this.status,
      secret: secret ?? this.secret,
      joinedAt: joinedAt ?? this.joinedAt,
      calledAt: calledAt is _isc.UndefinedSentinel ? this.calledAt : calledAt,
    );
  }
}
