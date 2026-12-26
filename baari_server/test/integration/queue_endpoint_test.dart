import 'package:baari_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Queue endpoint', (sessionBuilder, endpoints) {
    test('full flow: create, join, watch live, call next, leave', () async {
      final created = await endpoints.queue.createRoom(
        sessionBuilder,
        'City Clinic',
      );
      expect(created.code, hasLength(6));

      final updates = <QueueSnapshot>[];
      final sub = endpoints.queue
          .watch(sessionBuilder, created.code.toLowerCase())
          .listen(updates.add);
      await Future<void>.delayed(Duration(milliseconds: 200));

      final a = await endpoints.queue.join(
        sessionBuilder,
        created.code,
        'Asha Rao',
      );
      final b = await endpoints.queue.join(
        sessionBuilder,
        created.code,
        'Bilal',
      );
      expect([a.number, b.number], [1, 2]);

      var snap = await endpoints.queue.callNext(
        sessionBuilder,
        created.code,
        created.staffKey,
      );
      expect(snap.nowServing, 1);
      expect(snap.nowServingName, 'Asha R.');
      expect(snap.waiting.single.number, 2);

      await endpoints.queue.leave(
        sessionBuilder,
        created.code,
        b.id!,
        b.secret,
      );
      snap = await endpoints.queue.getQueue(sessionBuilder, created.code);
      expect(snap.waiting, isEmpty);

      snap = await endpoints.queue.callNext(
        sessionBuilder,
        created.code,
        created.staffKey,
      );
      expect(snap.nowServing, 0);
      expect(snap.servedToday, 1);

      await Future<void>.delayed(Duration(milliseconds: 200));
      await sub.cancel();
      // First paint + 2 joins + call + leave + call.
      expect(updates.length, greaterThanOrEqualTo(6));
      expect(updates.last.servedToday, 1);
    });

    test('staff actions need the staff key', () async {
      final created = await endpoints.queue.createRoom(
        sessionBuilder,
        'Office',
      );
      expect(
        () => endpoints.queue.callNext(sessionBuilder, created.code, 'wrong'),
        throwsA(isA<BaariException>()),
      );
    });

    test('a paused queue refuses new joiners', () async {
      final created = await endpoints.queue.createRoom(sessionBuilder, 'Bank');
      await endpoints.queue.setOpen(
        sessionBuilder,
        created.code,
        created.staffKey,
        false,
      );
      expect(
        () => endpoints.queue.join(sessionBuilder, created.code, 'Late'),
        throwsA(isA<BaariException>()),
      );
    });

    test('nobody can leave with a wrong secret', () async {
      final created = await endpoints.queue.createRoom(sessionBuilder, 'Mess');
      final t = await endpoints.queue.join(sessionBuilder, created.code, 'Dev');
      expect(
        () =>
            endpoints.queue.leave(sessionBuilder, created.code, t.id!, 'nope'),
        throwsA(isA<BaariException>()),
      );
    });

    test('unknown code gives a clear error', () async {
      expect(
        () => endpoints.queue.getQueue(sessionBuilder, 'ZZZZZZ'),
        throwsA(isA<BaariException>()),
      );
    });
  });
}
