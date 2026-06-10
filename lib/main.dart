import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'screens/cooking_screen.dart';
import 'screens/done_screen.dart';
import 'screens/doneness_screen.dart';
import 'screens/flip_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/ready_screen.dart';
import 'screens/rest_screen.dart';
import 'screens/summary_screen.dart';

void main() {
  runApp(const ProviderScope(child: SteakTimerApp()));
}

class SteakTimerApp extends StatelessWidget {
  const SteakTimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Steak Timer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      initialRoute: '/home',
      routes: {
        '/home': (_) => const HomeScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/doneness': (_) => const DonenessScreen(),
        '/ready': (_) => const ReadyScreen(),
        '/cooking': (_) => const CookingScreen(),
        '/flip': (_) => const FlipScreen(),
        '/done': (_) => const DoneScreen(),
        '/rest': (_) => const RestScreen(),
        '/summary': (_) => const SummaryScreen(),
      },
    );
  }
}
