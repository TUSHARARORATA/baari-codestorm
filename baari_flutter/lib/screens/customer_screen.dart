import 'package:baari_client/baari_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../main.dart';
import '../widgets/live_queue.dart';

/// What a person in line sees: their number, their place, and the wait.
class CustomerScreen extends StatefulWidget {
  const CustomerScreen({super.key, required this.code});
  final String code;

  @override
  State<CustomerScreen> createState() => _CustomerScreenState();
}

class _CustomerScreenState extends State<CustomerScreen> {
  late final LiveQueue live = LiveQueue(widget.code.toUpperCase());
  final _name = TextEditingController();
  (int, int, String)? _ticket; // id, number, secret
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    LocalStore.ticket(live.code).then((t) => setState(() => _ticket = t));
  }

  @override
  void dispose() {
    live.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    if (_name.text.trim().isEmpty) return;
    setState(() => _busy = true);
    try {
      final t = await client.queue.join(live.code, _name.text);
      await LocalStore.saveTicket(live.code, t);
      setState(() => _ticket = (t.id!, t.number, t.secret));
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _leave() async {
    final t = _ticket;
    if (t == null) return;
    try {
      await client.queue.leave(live.code, t.$1, t.$3);
    } catch (_) {
      // Already served or removed: forgetting it locally is still right.
    }
    await LocalStore.clearTicket(live.code);
    setState(() => _ticket = null);
  }

  Future<void> _forget() async {
    await LocalStore.clearTicket(live.code);
    setState(() => _ticket = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Queue ${live.code}'),
        actions: [
          ListenableBuilder(
            listenable: live,
            builder: (_, _) => Padding(
              padding: const EdgeInsets.only(right: 16),
              child: LiveDot(live: live.connected),
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: live,
        builder: (context, _) {
          final snap = live.snapshot;
          if (live.error != null) {
            return PageBody(
              child: Text(live.error!, textAlign: TextAlign.center),
            );
          }
          if (snap == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return PageBody(child: _body(context, snap));
        },
      ),
    );
  }

  Widget _body(BuildContext context, QueueSnapshot snap) {
    final t = Theme.of(context).textTheme;
    final mine = _ticket;
    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          snap.name,
          style: t.headlineMedium!.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          snap.nowServing == 0
              ? 'Counter is free · ${snap.waiting.length} waiting'
              : 'Now serving #${snap.nowServing} · ${snap.waiting.length} waiting',
          style: t.titleMedium,
        ),
        const SizedBox(height: 20),
      ],
    );

    if (mine == null) {
      final eta = snap.waiting.isEmpty
          ? (snap.nowServing == 0 ? 0 : snap.avgServiceSeconds.round())
          : snap.waiting.last.estimatedWaitSeconds +
                snap.avgServiceSeconds.round();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          if (!snap.isOpen)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'This counter is paused and not taking new people right now.',
                ),
              ),
            )
          else ...[
            Text(
              'If you join now, expected wait: ${formatWait(eta)}',
              style: t.bodyLarge,
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('customerName'),
              controller: _name,
              decoration: const InputDecoration(labelText: 'Your name'),
              onSubmitted: (_) => _join(),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              key: const Key('takeNumber'),
              onPressed: _busy ? null : _join,
              icon: const Icon(Icons.confirmation_number),
              label: const Text('Take a number'),
            ),
          ],
        ],
      );
    }

    final (_, number, _) = mine;
    final myEntry = snap.waiting.where((w) => w.number == number).firstOrNull;
    final isCalled = snap.nowServing == number;
    final scheme = Theme.of(context).colorScheme;

    late final Widget status;
    if (isCalled) {
      status = Card(
        color: saffron,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(Icons.campaign, size: 48, color: ink),
              Text(
                "It's your turn!",
                style: t.headlineMedium!.copyWith(
                  color: ink,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                'Please go to the counter now.',
                style: t.titleMedium!.copyWith(color: ink),
              ),
            ],
          ),
        ),
      );
    } else if (myEntry != null) {
      status = Column(
        children: [
          Text(
            myEntry.position == 1
                ? "You're next"
                : 'You are #${myEntry.position} in line',
            style: t.headlineSmall!.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Estimated wait: ${formatWait(myEntry.estimatedWaitSeconds)}',
            style: t.titleMedium,
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: 1 / (myEntry.position + 1),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 8),
          Text(
            'Keep this page open. It updates by itself.',
            style: t.bodySmall,
          ),
        ],
      );
    } else {
      status = Column(
        children: [
          Text('Your number is no longer in the line.', style: t.titleMedium),
          const SizedBox(height: 4),
          Text('You were served, skipped, or left.', style: t.bodyMedium),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _forget,
            child: const Text('Take a new number'),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        Card(
          color: scheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Column(
              children: [
                Text('YOUR NUMBER', style: t.labelLarge),
                Text(
                  '$number',
                  key: const Key('myNumber'),
                  style: t.displayLarge!.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        status,
        const SizedBox(height: 24),
        if (myEntry != null)
          OutlinedButton.icon(
            onPressed: _leave,
            icon: const Icon(Icons.logout),
            label: const Text('Leave the queue'),
          ),
      ],
    );
  }
}
