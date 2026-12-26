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

abstract class WaitingEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WaitingEntry._({
    required this.ticketId,
    required this.number,
    required this.displayName,
    required this.position,
    required this.estimatedWaitSeconds,
  });

  factory WaitingEntry({
    required int ticketId,
    required int number,
    required String displayName,
    required int position,
    required int estimatedWaitSeconds,
  }) = _WaitingEntryImpl;

  factory WaitingEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return WaitingEntry(
      ticketId: jsonSerialization['ticketId'] as int,
      number: jsonSerialization['number'] as int,
      displayName: jsonSerialization['displayName'] as String,
      position: jsonSerialization['position'] as int,
      estimatedWaitSeconds: jsonSerialization['estimatedWaitSeconds'] as int,
    );
  }

  int ticketId;

  int number;

  /// First name plus initial only, for privacy on public screens.
  String displayName;

  int position;

  int estimatedWaitSeconds;

  /// Returns a shallow copy of this [WaitingEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WaitingEntry copyWith({
    int? ticketId,
    int? number,
    String? displayName,
    int? position,
    int? estimatedWaitSeconds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WaitingEntry',
      'ticketId': ticketId,
      'number': number,
      'displayName': displayName,
      'position': position,
      'estimatedWaitSeconds': estimatedWaitSeconds,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WaitingEntry',
      'ticketId': ticketId,
      'number': number,
      'displayName': displayName,
      'position': position,
      'estimatedWaitSeconds': estimatedWaitSeconds,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WaitingEntryImpl extends WaitingEntry {
  _WaitingEntryImpl({
    required int ticketId,
    required int number,
    required String displayName,
    required int position,
    required int estimatedWaitSeconds,
  }) : super._(
         ticketId: ticketId,
         number: number,
         displayName: displayName,
         position: position,
         estimatedWaitSeconds: estimatedWaitSeconds,
       );

  /// Returns a shallow copy of this [WaitingEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WaitingEntry copyWith({
    int? ticketId,
    int? number,
    String? displayName,
    int? position,
    int? estimatedWaitSeconds,
  }) {
    return WaitingEntry(
      ticketId: ticketId ?? this.ticketId,
      number: number ?? this.number,
      displayName: displayName ?? this.displayName,
      position: position ?? this.position,
      estimatedWaitSeconds: estimatedWaitSeconds ?? this.estimatedWaitSeconds,
    );
  }
}
