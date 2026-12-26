import 'package:baari_server/src/generated/protocol.dart';
import 'package:baari_server/src/queue/queue_logic.dart';
import 'package:test/test.dart';

void main() {
  final t0 = DateTime.utc(2027, 1, 5, 10);

  test('codes are normalised for typing mistakes', () {
    expect(normalizeCode(' k7p-2qx '), 'K7P2QX');
  });

  test('public screens show first name and last initial only', () {
    expect(displayName('Priya Sharma'), 'Priya S.');
    expect(displayName('  Ravi  '), 'Ravi');
    expect(displayName('Anil Kumar Verma'), 'Anil V.');
  });

  group('updateAverage', () {
    test('first call keeps the default', () {
      expect(updateAverage(120, null, t0), 120);
    });
    test('blends in the real gap', () {
      final avg = updateAverage(120, t0, t0.add(Duration(seconds: 60)));
      expect(avg, closeTo(102, 0.001));
    });
    test('ignores double taps and long breaks', () {
      expect(updateAverage(120, t0, t0.add(Duration(seconds: 3))), 120);
      expect(updateAverage(120, t0, t0.add(Duration(hours: 1))), 120);
    });
  });

  test('snapshot orders waiting people and estimates their wait', () {
    final room = QueueRoom(
      id: 1,
      code: 'ABC234',
      name: 'Fee counter',
      staffKey: 'secret-staff-key',
      nextNumber: 5,
      nowServing: 1,
      avgServiceSeconds: 100,
      isOpen: true,
      createdAt: t0,
      lastCalledAt: t0,
    );
    Ticket ticket(int id, int n, String status) => Ticket(
      id: id,
      roomId: 1,
      number: n,
      name: 'Person $n',
      status: status,
      secret: 'secret-$n',
      joinedAt: t0,
    );
    final snap = buildSnapshot(
      room,
      [
        ticket(3, 3, 'waiting'),
        ticket(1, 1, 'called'),
        ticket(2, 2, 'waiting'),
      ],
      4,
      t0.add(Duration(seconds: 40)),
    );
    expect(snap.nowServing, 1);
    expect(snap.waiting.map((w) => w.number), [2, 3]);
    expect(snap.waiting.map((w) => w.position), [1, 2]);
    // 60 s left for the person at the counter, then 100 s each.
    expect(snap.waiting.map((w) => w.estimatedWaitSeconds), [60, 160]);
    expect(snap.servedToday, 4);
    // Secrets never leave the server.
    final json = snap.toJson().toString();
    expect(json.contains('secret'), isFalse);
  });
}
