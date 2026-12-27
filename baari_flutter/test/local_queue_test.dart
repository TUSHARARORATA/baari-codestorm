import 'package:baari_client/baari_client.dart';
import 'package:baari/local_queue.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('join, call, skip, leave and pause follow the server rules', () async {
    final q = LocalQueue();
    final room = await q.createRoom('OPD');
    final a = await q.join(room.code, 'Asha Rao');
    final b = await q.join(room.code, 'Imran Khan');
    await q.join(room.code, 'Meera');
    expect([a.number, b.number], [1, 2]);

    var s = await q.callNext(room.code, room.staffKey);
    expect([s.nowServing, s.nowServingName, s.waiting.length], [1, 'Asha R.', 2]);
    await q.leave(room.code, b.id!, b.secret);
    s = await q.callNext(room.code, room.staffKey);
    expect([s.nowServing, s.servedToday], [3, 1]);
    s = await q.skip(room.code, room.staffKey, 3);
    expect(s.nowServing, 0);

    await q.setOpen(room.code, room.staffKey, false);
    expect(q.join(room.code, 'Late'), throwsA(isA<BaariException>()));
    expect(q.callNext(room.code, 'wrong'), throwsA(isA<BaariException>()));
    expect(q.leave(room.code, a.id!, 'wrong'), throwsA(isA<BaariException>()));
  });

  test('watch sends a new snapshot when another tab changes the queue', () async {
    final q = LocalQueue();
    final room = await q.createRoom('OPD');
    final counts = q.watch(room.code).map((s) => s.waiting.length).take(2).toList();
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await LocalQueue().join(room.code, 'Asha');
    expect(await counts, [0, 1]);
  });
}
