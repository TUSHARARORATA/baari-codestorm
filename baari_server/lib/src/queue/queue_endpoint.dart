import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'queue_logic.dart';

/// Live virtual queues. Anyone can create a room, join one by code, and
/// watch it update in real time. Staff actions need the room's staff key.
class QueueEndpoint extends Endpoint {
  static final _rng = Random.secure();

  static String _token(int length, String alphabet) => List.generate(
    length,
    (_) => alphabet[_rng.nextInt(alphabet.length)],
  ).join();

  static String _channel(String code) => 'baari_room_$code';

  Future<QueueRoom> _room(Session session, String code) async {
    final room = await QueueRoom.db.findFirstRow(
      session,
      where: (t) => t.code.equals(normalizeCode(code)),
    );
    if (room == null) {
      throw BaariException(message: 'No queue found with code $code.');
    }
    return room;
  }

  Future<QueueRoom> _staffRoom(
    Session session,
    String code,
    String staffKey,
  ) async {
    final room = await _room(session, code);
    if (room.staffKey != staffKey) {
      throw BaariException(message: 'Wrong staff key for this queue.');
    }
    return room;
  }

  Future<QueueSnapshot> _snapshot(Session session, QueueRoom room) async {
    final tickets = await Ticket.db.find(
      session,
      where: (t) =>
          t.roomId.equals(room.id!) &
          (t.status.equals('waiting') | t.status.equals('called')),
      orderBy: (t) => t.number,
    );
    final served = await Ticket.db.count(
      session,
      where: (t) => t.roomId.equals(room.id!) & t.status.equals('served'),
    );
    return buildSnapshot(room, tickets, served, DateTime.now().toUtc());
  }

  Future<QueueSnapshot> _publish(Session session, QueueRoom room) async {
    final snap = await _snapshot(session, room);
    await session.messages.postMessage(_channel(room.code), snap);
    return snap;
  }

  /// Creates a new queue and returns its public code and the staff key.
  Future<RoomCreated> createRoom(Session session, String name) async {
    final clean = name.trim();
    if (clean.isEmpty || clean.length > 60) {
      throw BaariException(message: 'Give the queue a name (1-60 letters).');
    }
    for (var attempt = 0; attempt < 5; attempt++) {
      final code = _token(6, codeAlphabet);
      final exists = await QueueRoom.db.count(
        session,
        where: (t) => t.code.equals(code),
      );
      if (exists > 0) continue;
      final room = await QueueRoom.db.insertRow(
        session,
        QueueRoom(
          code: code,
          name: clean,
          staffKey: _token(20, '${codeAlphabet}abcdefghjkmnpqrstuvwxyz'),
          nextNumber: 1,
          nowServing: 0,
          avgServiceSeconds: defaultServiceSeconds,
          isOpen: true,
          createdAt: DateTime.now().toUtc(),
        ),
      );
      return RoomCreated(code: room.code, staffKey: room.staffKey);
    }
    throw BaariException(message: 'Could not create a queue, try again.');
  }

  /// Current state of a queue, for a first paint before the stream connects.
  Future<QueueSnapshot> getQueue(Session session, String code) async =>
      _snapshot(session, await _room(session, code));

  /// Takes a number in the queue.
  Future<Ticket> join(Session session, String code, String name) async {
    final clean = name.trim();
    if (clean.isEmpty || clean.length > 40) {
      throw BaariException(message: 'Enter your name (1-40 letters).');
    }
    final room = await _room(session, code);
    if (!room.isOpen) {
      throw BaariException(
        message: '${room.name} is not taking new people right now.',
      );
    }
    // Claim the number atomically so two people joining at once never share it.
    final claimed = await session.db.unsafeQuery(
      'UPDATE queue_room SET "nextNumber" = "nextNumber" + 1 '
      'WHERE id = @id RETURNING "nextNumber" - 1',
      parameters: QueryParameters.named({'id': room.id}),
    );
    final number = claimed.first.first as int;
    final ticket = await Ticket.db.insertRow(
      session,
      Ticket(
        roomId: room.id!,
        number: number,
        name: clean,
        status: 'waiting',
        secret: _token(16, codeAlphabet),
        joinedAt: DateTime.now().toUtc(),
      ),
    );
    await _publish(session, room);
    return ticket;
  }

  /// Leaves the queue. Needs the ticket's secret, which only its holder has.
  Future<void> leave(
    Session session,
    String code,
    int ticketId,
    String secret,
  ) async {
    final room = await _room(session, code);
    final ticket = await Ticket.db.findById(session, ticketId);
    if (ticket == null || ticket.roomId != room.id || ticket.secret != secret) {
      throw BaariException(message: 'Ticket not found.');
    }
    if (ticket.status == 'waiting' || ticket.status == 'called') {
      ticket.status = 'left';
      await Ticket.db.updateRow(session, ticket, columns: (t) => [t.status]);
      await _publish(session, room);
    }
  }

  /// Staff: marks the current person served and calls the next one.
  Future<QueueSnapshot> callNext(
    Session session,
    String code,
    String staffKey,
  ) async {
    final room = await _staffRoom(session, code, staffKey);
    final now = DateTime.now().toUtc();
    final active = await Ticket.db.find(
      session,
      where: (t) =>
          t.roomId.equals(room.id!) &
          (t.status.equals('waiting') | t.status.equals('called')),
      orderBy: (t) => t.number,
    );
    for (final t in active.where((t) => t.status == 'called')) {
      t.status = 'served';
      await Ticket.db.updateRow(session, t);
    }
    final next = active.where((t) => t.status == 'waiting').firstOrNull;
    if (next != null) {
      next.status = 'called';
      next.calledAt = now;
      await Ticket.db.updateRow(session, next);
      room.nowServing = next.number;
    } else {
      room.nowServing = 0;
    }
    room.avgServiceSeconds = updateAverage(
      room.avgServiceSeconds,
      room.lastCalledAt,
      now,
    );
    room.lastCalledAt = next == null ? null : now;
    await QueueRoom.db.updateRow(
      session,
      room,
      columns: (t) => [t.nowServing, t.avgServiceSeconds, t.lastCalledAt],
    );
    return _publish(session, room);
  }

  /// Staff: skips someone who is not present.
  Future<QueueSnapshot> skip(
    Session session,
    String code,
    String staffKey,
    int ticketId,
  ) async {
    final room = await _staffRoom(session, code, staffKey);
    final ticket = await Ticket.db.findById(session, ticketId);
    if (ticket == null || ticket.roomId != room.id) {
      throw BaariException(message: 'Ticket not found.');
    }
    ticket.status = 'skipped';
    await Ticket.db.updateRow(session, ticket);
    if (room.nowServing == ticket.number) {
      room.nowServing = 0;
      await QueueRoom.db.updateRow(
        session,
        room,
        columns: (t) => [t.nowServing],
      );
    }
    return _publish(session, room);
  }

  /// Staff: pauses or reopens the queue for new joiners.
  Future<QueueSnapshot> setOpen(
    Session session,
    String code,
    String staffKey,
    bool open,
  ) async {
    final room = await _staffRoom(session, code, staffKey);
    room.isOpen = open;
    await QueueRoom.db.updateRow(session, room, columns: (t) => [t.isOpen]);
    return _publish(session, room);
  }

  /// Live updates: the current state now, then a new snapshot on every change.
  Stream<QueueSnapshot> watch(Session session, String code) async* {
    final room = await _room(session, code);
    yield await _snapshot(session, room);
    yield* session.messages.createStream<QueueSnapshot>(_channel(room.code));
  }
}
