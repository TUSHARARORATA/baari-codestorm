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
import 'package:baari_client/src/protocol/queue/queue_snapshot.dart'
    as _ikuk5jid;
import 'package:baari_client/src/protocol/queue/room_created.dart' as _ikz3jjos;
import 'package:baari_client/src/protocol/queue/ticket.dart' as _ieuqmwv6;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Live virtual queues. Anyone can create a room, join one by code, and
/// watch it update in real time. Staff actions need the room's staff key.
/// {@category Endpoint}
class EndpointQueue extends _isc.EndpointRef {
  EndpointQueue(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'queue';

  /// Creates a new queue and returns its public code and the staff key.
  _ida.Future<_ikz3jjos.RoomCreated> createRoom(String name) =>
      caller.callServerEndpoint<_ikz3jjos.RoomCreated>(
        'queue',
        'createRoom',
        {'name': name},
      );

  /// Current state of a queue, for a first paint before the stream connects.
  _ida.Future<_ikuk5jid.QueueSnapshot> getQueue(String code) =>
      caller.callServerEndpoint<_ikuk5jid.QueueSnapshot>(
        'queue',
        'getQueue',
        {'code': code},
      );

  /// Takes a number in the queue.
  _ida.Future<_ieuqmwv6.Ticket> join(
    String code,
    String name,
  ) => caller.callServerEndpoint<_ieuqmwv6.Ticket>(
    'queue',
    'join',
    {
      'code': code,
      'name': name,
    },
  );

  /// Leaves the queue. Needs the ticket's secret, which only its holder has.
  _ida.Future<void> leave(
    String code,
    int ticketId,
    String secret,
  ) => caller.callServerEndpoint<void>(
    'queue',
    'leave',
    {
      'code': code,
      'ticketId': ticketId,
      'secret': secret,
    },
  );

  /// Staff: marks the current person served and calls the next one.
  _ida.Future<_ikuk5jid.QueueSnapshot> callNext(
    String code,
    String staffKey,
  ) => caller.callServerEndpoint<_ikuk5jid.QueueSnapshot>(
    'queue',
    'callNext',
    {
      'code': code,
      'staffKey': staffKey,
    },
  );

  /// Staff: skips someone who is not present.
  _ida.Future<_ikuk5jid.QueueSnapshot> skip(
    String code,
    String staffKey,
    int ticketId,
  ) => caller.callServerEndpoint<_ikuk5jid.QueueSnapshot>(
    'queue',
    'skip',
    {
      'code': code,
      'staffKey': staffKey,
      'ticketId': ticketId,
    },
  );

  /// Staff: pauses or reopens the queue for new joiners.
  _ida.Future<_ikuk5jid.QueueSnapshot> setOpen(
    String code,
    String staffKey,
    bool open,
  ) => caller.callServerEndpoint<_ikuk5jid.QueueSnapshot>(
    'queue',
    'setOpen',
    {
      'code': code,
      'staffKey': staffKey,
      'open': open,
    },
  );

  /// Live updates: the current state now, then a new snapshot on every change.
  _ida.Stream<_ikuk5jid.QueueSnapshot> watch(String code) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ikuk5jid.QueueSnapshot>,
        _ikuk5jid.QueueSnapshot
      >(
        'queue',
        'watch',
        {'code': code},
        {},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointQueue queue = EndpointQueue(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {'queue': queue};

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
