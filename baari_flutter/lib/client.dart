import 'local_queue.dart';

/// Browser-only copy: the same calls the app makes to its Serverpod server,
/// answered from this browser's storage. The server version is on `main`.
class LocalClient {
  final queue = LocalQueue();
}

final client = LocalClient();
