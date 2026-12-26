// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../main.dart';
import '../widgets/live_queue.dart';

/// Full-screen board for a TV or monitor at the counter.
class BoardScreen extends StatefulWidget {
  const BoardScreen({super.key, required this.code});
  final String code;

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen> {
  late final LiveQueue live = LiveQueue(widget.code.toUpperCase());

  @override
  void dispose() {
    live.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: ink,
      body: ListenableBuilder(
        listenable: live,
        builder: (context, _) {
          final snap = live.snapshot;
          if (live.error != null) {
            return Center(
              child: Text(
                live.error!,
                style: const TextStyle(color: Colors.white),
              ),
            );
          }
          if (snap == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final next = snap.waiting.take(5).toList();
          return Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        snap.name,
                        style: t.headlineMedium!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    LiveDot(live: live.connected),
                  ],
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'NOW SERVING',
                              style: t.headlineSmall!.copyWith(
                                color: saffron,
                                letterSpacing: 4,
                              ),
                            ),
                            FittedBox(
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 400),
                                transitionBuilder: (c, a) =>
                                    ScaleTransition(scale: a, child: c),
                                child: Text(
                                  snap.nowServing == 0
                                      ? '—'
                                      : '${snap.nowServing}',
                                  key: ValueKey(snap.nowServing),
                                  style: const TextStyle(
                                    fontSize: 220,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              snap.nowServingName ?? '',
                              style: t.displaySmall!.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'NEXT',
                              style: t.titleLarge!.copyWith(
                                color: saffron,
                                letterSpacing: 4,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (next.isEmpty)
                              Text(
                                'Nobody waiting',
                                style: t.headlineSmall!.copyWith(
                                  color: Colors.white54,
                                ),
                              ),
                            for (final w in next)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                child: Text(
                                  '${w.number}   ${w.displayName}',
                                  style: t.headlineMedium!.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            if (snap.waiting.length > 5)
                              Text(
                                '+${snap.waiting.length - 5} more',
                                style: t.titleMedium!.copyWith(
                                  color: Colors.white54,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(6),
                      child: QrImageView(
                        data: appLink('join', snap.code),
                        size: 110,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Text(
                        'Scan to take a number, or open the app and enter code ${snap.code}',
                        style: t.headlineSmall!.copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
