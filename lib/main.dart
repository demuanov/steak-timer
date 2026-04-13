import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const SteakTimerApp());
}

class SteakTimerApp extends StatelessWidget {
  const SteakTimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Steak Timer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}
