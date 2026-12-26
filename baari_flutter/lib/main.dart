// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'client.dart';
import 'screens/board_screen.dart';
import 'screens/customer_screen.dart';
import 'screens/home_screen.dart';
import 'screens/staff_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const BaariApp());
}

const saffron = Color(0xFFFF8A1F);
const ink = Color(0xFF1B1A3A);

ThemeData _theme(Brightness b) {
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF3D3AB8),
    brightness: b,
  ).copyWith(tertiary: saffron);
  final base = ThemeData(colorScheme: scheme, useMaterial3: true);
  return base.copyWith(
    textTheme: GoogleFonts.spaceGroteskTextTheme(base.textTheme),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
  );
}

/// Reads the start screen from the link: ?join=CODE, ?staff=CODE or ?board=CODE.
Widget startScreen(Uri uri) {
  final q = uri.queryParameters;
  if (q['board'] != null) return BoardScreen(code: q['board']!);
  if (q['staff'] != null) return StaffScreen(code: q['staff']!);
  if (q['join'] != null) return CustomerScreen(code: q['join']!);
  return const HomeScreen();
}

class BaariApp extends StatelessWidget {
  const BaariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Baari: live queues',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      home: startScreen(Uri.base),
    );
  }
}
