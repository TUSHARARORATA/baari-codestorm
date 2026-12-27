import 'package:baari_client/baari_client.dart';

/// No 0/O or 1/I, so codes are easy to read aloud and type.
const codeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

/// Assumed minutes per person before the queue has any history.
const defaultServiceSeconds = 120.0;

String normalizeCode(String code) =>
    code.trim().toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

/// "Priya Sharma" -> "Priya S." so public screens don't show full names.
String displayName(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.length < 2) return parts.first;
  return '${parts.first} ${parts.last[0].toUpperCase()}.';
}

/// Rolling average of the time between calls. Gaps under 10 s (double taps)
/// or over 30 min (a lunch break) are ignored so one outlier can't wreck it.
double updateAverage(double current, DateTime? lastCalledAt, DateTime now) {
  if (lastCalledAt == null) return current;
  final gap = now.difference(lastCalledAt).inMilliseconds / 1000;
  if (gap < 10 || gap > 1800) return current;
  return current * 0.7 + gap * 0.3;
}

QueueSnapshot buildSnapshot(
  QueueRoom room,
  List<Ticket> active,
  int servedCount,
  DateTime now,
) {
  final called = active.where((t) => t.status == 'called').firstOrNull;
  final waiting = active.where((t) => t.status == 'waiting').toList()
    ..sort((a, b) => a.number.compareTo(b.number));
  // Time already spent on the person at the counter counts toward the wait.
  final elapsed = room.lastCalledAt == null || called == null
      ? 0.0
      : now.difference(room.lastCalledAt!).inSeconds.toDouble();
  final headStart = called == null
      ? 0.0
      : (room.avgServiceSeconds - elapsed).clamp(0, room.avgServiceSeconds);
  return QueueSnapshot(
    code: room.code,
    name: room.name,
    isOpen: room.isOpen,
    nowServing: called?.number ?? 0,
    nowServingName: called == null ? null : displayName(called.name),
    waiting: [
      for (var i = 0; i < waiting.length; i++)
        WaitingEntry(
          ticketId: waiting[i].id!,
          number: waiting[i].number,
          displayName: displayName(waiting[i].name),
          position: i + 1,
          estimatedWaitSeconds: (headStart + i * room.avgServiceSeconds)
              .round(),
        ),
    ],
    avgServiceSeconds: room.avgServiceSeconds,
    servedToday: servedCount,
    updatedAt: now,
  );
}
