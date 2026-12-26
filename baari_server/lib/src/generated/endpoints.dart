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
import 'package:serverpod/serverpod.dart' as _is;
import '../queue/queue_endpoint.dart' as _i2z3iif3;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'queue': _i2z3iif3.QueueEndpoint()
        ..initialize(
          server,
          'queue',
          null,
        ),
    };
    connectors['queue'] = _is.EndpointConnector(
      name: 'queue',
      endpoint: endpoints['queue']!,
      methodConnectors: {
        'createRoom': _is.MethodConnector(
          name: 'createRoom',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['queue'] as _i2z3iif3.QueueEndpoint).createRoom(
                    session,
                    params['name'],
                  ),
        ),
        'getQueue': _is.MethodConnector(
          name: 'getQueue',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['queue'] as _i2z3iif3.QueueEndpoint).getQueue(
                    session,
                    params['code'],
                  ),
        ),
        'join': _is.MethodConnector(
          name: 'join',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _i2z3iif3.QueueEndpoint).join(
                session,
                params['code'],
                params['name'],
              ),
        ),
        'leave': _is.MethodConnector(
          name: 'leave',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'secret': _is.ParameterDescription(
              name: 'secret',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _i2z3iif3.QueueEndpoint).leave(
                session,
                params['code'],
                params['ticketId'],
                params['secret'],
              ),
        ),
        'callNext': _is.MethodConnector(
          name: 'callNext',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'staffKey': _is.ParameterDescription(
              name: 'staffKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['queue'] as _i2z3iif3.QueueEndpoint).callNext(
                    session,
                    params['code'],
                    params['staffKey'],
                  ),
        ),
        'skip': _is.MethodConnector(
          name: 'skip',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'staffKey': _is.ParameterDescription(
              name: 'staffKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _i2z3iif3.QueueEndpoint).skip(
                session,
                params['code'],
                params['staffKey'],
                params['ticketId'],
              ),
        ),
        'setOpen': _is.MethodConnector(
          name: 'setOpen',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'staffKey': _is.ParameterDescription(
              name: 'staffKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'open': _is.ParameterDescription(
              name: 'open',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['queue'] as _i2z3iif3.QueueEndpoint).setOpen(
                    session,
                    params['code'],
                    params['staffKey'],
                    params['open'],
                  ),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['queue'] as _i2z3iif3.QueueEndpoint).watch(
                session,
                params['code'],
              ),
        ),
      },
    );
  }
}
