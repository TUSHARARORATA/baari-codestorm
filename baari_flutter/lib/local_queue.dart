import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:baari_client/baari_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'queue_logic.dart';

/// The rules of the server's QueueEndpoint, kept in browser storage.
/// Every tab of this browser reads the same storage, so staff, customer and
/// TV-board tabs stay in step. Other devices can't see it: that needs the server.
class LocalQueue {
  static final _rng = Random.secure();
  static const _every = Duration(milliseconds: 400);

  static String _token(int length) => List.generate(
    length,
    (_) => codeAlphabet[_rng.nextInt(codeAlphabet.length)],
  ).join();

  static String _key(String code) => 'local_room_${normalizeCode(code)}';

  Future<SharedPreferences> _store() async {
    final p = await SharedPreferences.getInstance();
    await p.reload(); // pick up changes made by other tabs
    return p;
  }

  Future<_Room> _room(String code) async {
    final raw = (await _store()).getString(_key(code));
    if (raw == null) {
      throw BaariException(
        message: 'No queue found with code $code in this browser.',
      );
    }
    return _Room.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<_Room> _staffRoom(String code, String staffKey) async {
    final r = await _room(code);
    if (r.room.staffKey != staffKey) {
      throw BaariException(message: 'Wrong staff key for this queue.');
    }
    return r;
  }

  Future<QueueSnapshot> _save(_Room r) async {
    await (await _store()).setString(_key(r.room.code), jsonEncode(r.toJson()));
    return r.snapshot();
  }

  Future<RoomCreated> createRoom(String name) async {
    final clean = name.trim();
    if (clean.isEmpty || clean.length > 60) {
      throw BaariException(message: 'Give the queue a name (1-60 letters).');
    }
    final room = QueueRoom(
      code: _token(6),
      name: clean,
      staffKey: _token(20),
      nextNumber: 1,
      nowServing: 0,
      avgServiceSeconds: defaultServiceSeconds,
      isOpen: true,
      createdAt: DateTime.now().toUtc(),
    );
    await _save(_Room(room, []));
    return RoomCreated(code: room.code, staffKey: room.staffKey);
  }

  Future<Ticket> join(String code, String name) async {
    final clean = name.trim();
    if (clean.isEmpty || clean.length > 40) {
      throw BaariException(message: 'Enter your name (1-40 letters).');
    }
    final r = await _room(code);
    if (!r.room.isOpen) {
      throw BaariException(
        message: '${r.room.name} is not taking new people right now.',
      );
    }
    final number = r.room.nextNumber++;
    final ticket = Ticket(
      id: number,
      roomId: 0,
      number: number,
      name: clean,
      status: 'waiting',
      secret: _token(16),
      joinedAt: DateTime.now().toUtc(),
    );
    r.tickets.add(ticket);
    await _save(r);
    return ticket;
  }

  Future<void> leave(String code, int ticketId, String secret) async {
    final r = await _room(code);
    final t = r.ticket(ticketId);
    if (t == null || t.secret != secret) {
      throw BaariException(message: 'Ticket not found.');
    }
    if (t.status == 'waiting' || t.status == 'called') {
      t.status = 'left';
      await _save(r);
    }
  }

  Future<QueueSnapshot> callNext(String code, String staffKey) async {
    final r = await _staffRoom(code, staffKey);
    final now = DateTime.now().toUtc();
    for (final t in r.tickets.where((t) => t.status == 'called')) {
      t.status = 'served';
    }
    final next = r.tickets.where((t) => t.status == 'waiting').firstOrNull;
    if (next != null) {
      next.status = 'called';
      next.calledAt = now;
    }
    r.room
      ..nowServing = next?.number ?? 0
      ..avgServiceSeconds = updateAverage(
        r.room.avgServiceSeconds,
        r.room.lastCalledAt,
        now,
      )
      ..lastCalledAt = next == null ? null : now;
    return _save(r);
  }

  Future<QueueSnapshot> skip(String code, String staffKey, int ticketId) async {
    final r = await _staffRoom(code, staffKey);
    final t = r.ticket(ticketId);
    if (t == null) throw BaariException(message: 'Ticket not found.');
    t.status = 'skipped';
    if (r.room.nowServing == t.number) r.room.nowServing = 0;
    return _save(r);
  }

  Future<QueueSnapshot> setOpen(String code, String staffKey, bool open) async {
    final r = await _staffRoom(code, staffKey);
    r.room.isOpen = open;
    return _save(r);
  }

  /// The state now, then again on each change by any tab.
  Stream<QueueSnapshot> watch(String code) async* {
    String? last;
    while (true) {
      final r = await _room(code);
      final state = jsonEncode(r.toJson());
      if (state != last) {
        last = state;
        yield r.snapshot();
      }
      await Future<void>.delayed(_every);
    }
  }
}

class _Room {
  _Room(this.room, this.tickets);

  factory _Room.fromJson(Map<String, dynamic> j) => _Room(
    QueueRoom.fromJson(j['room'] as Map<String, dynamic>),
    [
      for (final t in j['tickets'] as List)
        Ticket.fromJson(t as Map<String, dynamic>),
    ],
  );

  final QueueRoom room;
  final List<Ticket> tickets;

  Ticket? ticket(int id) => tickets.where((t) => t.id == id).firstOrNull;

  Map<String, dynamic> toJson() => {
    'room': room.toJson(),
    'tickets': [for (final t in tickets) t.toJson()],
  };

  QueueSnapshot snapshot() => buildSnapshot(
    room,
    [
      for (final t in tickets)
        if (t.status == 'waiting' || t.status == 'called') t,
    ],
    tickets.where((t) => t.status == 'served').length,
    DateTime.now().toUtc(),
  );
}
