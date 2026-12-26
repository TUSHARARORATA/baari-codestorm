// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';
import '../main.dart';
import '../widgets/live_queue.dart';
import 'customer_screen.dart';
import 'staff_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _code = TextEditingController();
  final _name = TextEditingController();
  bool _busy = false;

  void _join() {
    final code = _code.text.trim().toUpperCase();
    if (code.length < 4) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CustomerScreen(code: code),
      ),
    );
  }

  Future<void> _create() async {
    if (_name.text.trim().isEmpty) return;
    setState(() => _busy = true);
    try {
      final created = await client.queue.createRoom(_name.text);
      await LocalStore.saveStaffKey(created.code, created.staffKey);
      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => StaffScreen(code: created.code),
        ),
      );
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      body: PageBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: saffron,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'baari',
                    style: t.headlineSmall!.copyWith(
                      color: ink,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text('your turn, live', style: t.titleMedium),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Stop standing in line.',
              style: t.displaySmall!.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'Take a number from your phone, see your place move in real time, '
              'and walk back when it is your turn. Made for clinic counters, '
              'college offices, ration shops and repair desks.',
              style: t.bodyLarge,
            ),
            const SizedBox(height: 28),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Join a queue', style: t.titleLarge),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('joinCode'),
                      controller: _code,
                      textCapitalization: TextCapitalization.characters,
                      decoration: const InputDecoration(
                        labelText: 'Queue code (e.g. K7P2QX)',
                      ),
                      onSubmitted: (_) => _join(),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      key: const Key('joinGo'),
                      onPressed: _join,
                      icon: const Icon(Icons.login),
                      label: const Text('Open queue'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Run a counter', style: t.titleLarge),
                    const SizedBox(height: 4),
                    Text(
                      'Free. No sign-up. You get a staff console, a join link and a TV board.',
                      style: t.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      key: const Key('roomName'),
                      controller: _name,
                      decoration: const InputDecoration(
                        labelText: 'Counter name (e.g. Dr. Mehta OPD)',
                      ),
                      onSubmitted: (_) => _create(),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.tonalIcon(
                      key: const Key('createGo'),
                      onPressed: _busy ? null : _create,
                      icon: const Icon(Icons.add_business),
                      label: Text(_busy ? 'Creating…' : 'Start a live queue'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Built with Flutter and Serverpod: every screen updates over a live '
              'Serverpod stream the moment anyone joins, leaves or is called.',
              style: t.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
