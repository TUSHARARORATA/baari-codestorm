import 'dart:async';

import 'package:baari_client/baari_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../client.dart';

/// Keeps one Serverpod stream open for a queue and reconnects if it drops.
class LiveQueue extends ChangeNotifier {
  LiveQueue(this.code) {
    _connect();
  }

  final String code;
  QueueSnapshot? snapshot;
  String? error;
  bool connected = false;
  StreamSubscription<QueueSnapshot>? _sub;
  Timer? _retry;
  bool _disposed = false;

  void _connect() {
    _sub?.cancel();
    _sub = client.queue
        .watch(code)
        .listen(
          (snap) {
            snapshot = snap;
            error = null;
            connected = true;
            notifyListeners();
          },
          onError: (Object e) {
            connected = false;
            if (e is BaariException) {
              error = e.message;
              notifyListeners();
              return; // A real "not found" error: don't hammer the server.
            }
            notifyListeners();
            _scheduleRetry();
          },
          onDone: () {
            connected = false;
            notifyListeners();
            _scheduleRetry();
          },
        );
  }

  void _scheduleRetry() {
    if (_disposed) return;
    _retry?.cancel();
    _retry = Timer(const Duration(seconds: 2), _connect);
  }

  @override
  void dispose() {
    _disposed = true;
    _retry?.cancel();
    _sub?.cancel();
    super.dispose();
  }
}

/// Small local store so a refresh keeps your ticket or your staff key.
class LocalStore {
  static Future<SharedPreferences> get _p => SharedPreferences.getInstance();

  static Future<void> saveStaffKey(String code, String key) async =>
      (await _p).setString('staff_$code', key);
  static Future<String?> staffKey(String code) async =>
      (await _p).getString('staff_$code');

  static Future<void> saveTicket(String code, Ticket t) async =>
      (await _p).setString('ticket_$code', '${t.id}|${t.number}|${t.secret}');
  static Future<(int, int, String)?> ticket(String code) async {
    final raw = (await _p).getString('ticket_$code');
    if (raw == null) return null;
    final parts = raw.split('|');
    return (int.parse(parts[0]), int.parse(parts[1]), parts[2]);
  }

  static Future<void> clearTicket(String code) async =>
      (await _p).remove('ticket_$code');
}

String formatWait(int seconds) {
  if (seconds < 45) return 'any moment';
  final minutes = (seconds / 60).round();
  if (minutes < 60) return '~$minutes min';
  return '~${minutes ~/ 60} h ${minutes % 60} min';
}

String appLink(String param, String code) =>
    '${Uri.base.origin}${Uri.base.path}?$param=$code';

/// The badge that shows whether the live connection is up.
class LiveDot extends StatelessWidget {
  const LiveDot({super.key, required this.live});
  final bool live;

  @override
  Widget build(BuildContext context) {
    final color = live ? const Color(0xFF1DB954) : Colors.grey;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          live ? 'LIVE' : 'reconnecting…',
          style: TextStyle(color: color, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

/// Centered, width-limited page body used by every screen.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.child, this.maxWidth = 560});
  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: child,
          ),
        ),
      ),
    );
  }
}

void showError(BuildContext context, Object e) {
  final msg = e is BaariException
      ? e.message
      : 'Could not reach the server. Try again.';
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
}
