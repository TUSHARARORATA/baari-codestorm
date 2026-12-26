import 'package:baari_client/baari_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../client.dart';
import '../main.dart';
import '../widgets/live_queue.dart';

/// The counter's console: call the next person, skip no-shows, pause, share.
class StaffScreen extends StatefulWidget {
  const StaffScreen({super.key, required this.code});
  final String code;

  @override
  State<StaffScreen> createState() => _StaffScreenState();
}

class _StaffScreenState extends State<StaffScreen> {
  late final LiveQueue live = LiveQueue(widget.code.toUpperCase());
  String? _key;
  bool _loaded = false;
  bool _busy = false;
  final _keyInput = TextEditingController();

  @override
  void initState() {
    super.initState();
    LocalStore.staffKey(live.code).then(
      (k) => setState(() {
        _key = k;
        _loaded = true;
      }),
    );
  }

  @override
  void dispose() {
    live.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function(String key) action) async {
    final key = _key;
    if (key == null) return;
    setState(() => _busy = true);
    try {
      await action(key);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Staff · ${live.code}'),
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
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : _key == null
          ? _askKey(context)
          : ListenableBuilder(
              listenable: live,
              builder: (context, _) {
                if (live.error != null) {
                  return PageBody(child: Text(live.error!));
                }
                final snap = live.snapshot;
                if (snap == null) {
                  return const Center(child: CircularProgressIndicator());
                }
                return PageBody(maxWidth: 980, child: _console(context, snap));
              },
            ),
    );
  }

  Widget _askKey(BuildContext context) => PageBody(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'This browser does not hold the staff key for this queue. '
          'Paste it to manage the counter.',
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _keyInput,
          decoration: const InputDecoration(labelText: 'Staff key'),
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () async {
            final k = _keyInput.text.trim();
            if (k.isEmpty) return;
            await LocalStore.saveStaffKey(live.code, k);
            setState(() => _key = k);
          },
          child: const Text('Continue'),
        ),
      ],
    ),
  );

  Widget _console(BuildContext context, QueueSnapshot snap) {
    final t = Theme.of(context).textTheme;
    final joinLink = appLink('join', snap.code);
    final wide = MediaQuery.sizeOf(context).width > 760;

    final counter = Card(
      color: ink,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              snap.name,
              style: t.titleLarge!.copyWith(color: Colors.white70),
            ),
            const SizedBox(height: 8),
            Text('NOW SERVING', style: t.labelLarge!.copyWith(color: saffron)),
            Text(
              snap.nowServing == 0 ? '—' : '#${snap.nowServing}',
              key: const Key('nowServing'),
              style: t.displayLarge!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              snap.nowServingName ?? 'Counter is free',
              style: t.titleMedium!.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              key: const Key('callNext'),
              style: FilledButton.styleFrom(
                backgroundColor: saffron,
                foregroundColor: ink,
                padding: const EdgeInsets.symmetric(vertical: 18),
                textStyle: t.titleLarge!.copyWith(fontWeight: FontWeight.w800),
              ),
              onPressed: _busy || (snap.waiting.isEmpty && snap.nowServing == 0)
                  ? null
                  : () => _run((k) => client.queue.callNext(snap.code, k)),
              icon: const Icon(Icons.campaign),
              label: Text(
                snap.waiting.isEmpty ? 'Finish current' : 'Call next',
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                _stat(t, '${snap.waiting.length}', 'waiting'),
                _stat(t, '${snap.servedToday}', 'served'),
                _stat(
                  t,
                  formatWait(
                    snap.avgServiceSeconds.round(),
                  ).replaceAll('~', ''),
                  'per person',
                ),
              ],
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                'Taking new people',
                style: t.bodyLarge!.copyWith(color: Colors.white),
              ),
              value: snap.isOpen,
              onChanged: (v) =>
                  _run((k) => client.queue.setOpen(snap.code, k, v)),
            ),
          ],
        ),
      ),
    );

    final share = Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Scan to join', style: t.titleMedium),
            const SizedBox(height: 8),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(8),
              child: QrImageView(data: joinLink, size: 160),
            ),
            const SizedBox(height: 8),
            SelectableText(
              'Code ${snap.code}',
              style: t.headlineSmall!.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: 3,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: joinLink));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Join link copied')),
                    );
                  },
                  icon: const Icon(Icons.link),
                  label: const Text('Copy join link'),
                ),
                OutlinedButton.icon(
                  onPressed: () =>
                      launchUrl(Uri.parse(appLink('board', snap.code))),
                  icon: const Icon(Icons.tv),
                  label: const Text('Open TV board'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: _key!));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Staff key copied. Keep it private.'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.key),
                  label: const Text('Copy staff key'),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    final list = Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                'Waiting (${snap.waiting.length})',
                style: t.titleMedium,
              ),
            ),
            if (snap.waiting.isEmpty)
              const Padding(
                padding: EdgeInsets.all(8),
                child: Text('Nobody waiting. Share the code or QR.'),
              ),
            for (final w in snap.waiting)
              ListTile(
                leading: CircleAvatar(child: Text('${w.number}')),
                title: Text(w.displayName),
                subtitle: Text(
                  '#${w.position} in line · ${formatWait(w.estimatedWaitSeconds)}',
                ),
                trailing: IconButton(
                  tooltip: 'Skip (not present)',
                  icon: const Icon(Icons.person_off_outlined),
                  onPressed: () =>
                      _run((k) => client.queue.skip(snap.code, k, w.ticketId)),
                ),
              ),
          ],
        ),
      ),
    );

    if (!wide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          counter,
          const SizedBox(height: 12),
          list,
          const SizedBox(height: 12),
          share,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: Column(children: [counter, const SizedBox(height: 12), share]),
        ),
        const SizedBox(width: 12),
        Expanded(flex: 4, child: list),
      ],
    );
  }

  Widget _stat(TextTheme t, String value, String label) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: t.titleLarge!.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w800,
        ),
      ),
      Text(label, style: t.bodySmall!.copyWith(color: Colors.white70)),
    ],
  );
}
