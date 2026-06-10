import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/app_flow_controller.dart';
import '../widgets/watch_page.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return WatchPage(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🥩', style: TextStyle(fontSize: 38)),
          const SizedBox(height: 8),
          const Text('STEAK TIMER', style: TextStyle(letterSpacing: 2)),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () {
              ref.read(appFlowProvider.notifier).resetToIdle();
              Navigator.pushNamed(context, '/profile');
            },
            child: const Text('Start'),
          ),
        ],
      ),
    );
  }
}
