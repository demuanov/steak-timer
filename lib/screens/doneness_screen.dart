import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/app_flow_controller.dart';
import '../models/doneness.dart';
import '../widgets/rotary_listener.dart';
import '../widgets/watch_page.dart';

class DonenessScreen extends ConsumerWidget {
  const DonenessScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flow = ref.watch(appFlowProvider);

    return RotaryListener(
      onClockwise: () =>
          ref.read(appFlowProvider.notifier).selectNextDoneness(),
      onCounterClockwise: () =>
          ref.read(appFlowProvider.notifier).selectPreviousDoneness(),
      child: WatchPage(
        title: 'Doneness',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              flow.doneness.label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 25),
            ),
            const SizedBox(height: 6),
            Text(flow.doneness.targetTemp, textAlign: TextAlign.center),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => ref
                      .read(appFlowProvider.notifier)
                      .selectPreviousDoneness(),
                  icon: const Icon(Icons.rotate_left),
                ),
                const SizedBox(width: 18),
                IconButton(
                  onPressed: () =>
                      ref.read(appFlowProvider.notifier).selectNextDoneness(),
                  icon: const Icon(Icons.rotate_right),
                ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, '/ready'),
              child: const Text('Confirm'),
            ),
          ],
        ),
      ),
    );
  }
}
