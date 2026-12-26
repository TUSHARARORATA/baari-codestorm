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

abstract class RoomCreated
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomCreated._({
    required this.code,
    required this.staffKey,
  });

  factory RoomCreated({
    required String code,
    required String staffKey,
  }) = _RoomCreatedImpl;

  factory RoomCreated.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomCreated(
      code: jsonSerialization['code'] as String,
      staffKey: jsonSerialization['staffKey'] as String,
    );
  }

  String code;

  String staffKey;

  /// Returns a shallow copy of this [RoomCreated]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomCreated copyWith({
    String? code,
    String? staffKey,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomCreated',
      'code': code,
      'staffKey': staffKey,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomCreated',
      'code': code,
      'staffKey': staffKey,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoomCreatedImpl extends RoomCreated {
  _RoomCreatedImpl({
    required String code,
    required String staffKey,
  }) : super._(
         code: code,
         staffKey: staffKey,
       );

  /// Returns a shallow copy of this [RoomCreated]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomCreated copyWith({
    String? code,
    String? staffKey,
  }) {
    return RoomCreated(
      code: code ?? this.code,
      staffKey: staffKey ?? this.staffKey,
    );
  }
}
