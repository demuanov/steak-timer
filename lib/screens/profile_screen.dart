import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/app_flow_controller.dart';
import '../widgets/rotary_listener.dart';
import '../widgets/watch_page.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flow = ref.watch(appFlowProvider);
    final profile = flow.profile;

    return RotaryListener(
      onClockwise: () => ref.read(appFlowProvider.notifier).selectNextProfile(),
      onCounterClockwise: () =>
          ref.read(appFlowProvider.notifier).selectPreviousProfile(),
      child: WatchPage(
        title: 'Thickness',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${profile.name} (${profile.thicknessCm.toStringAsFixed(1)} cm)',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () => ref
                      .read(appFlowProvider.notifier)
                      .selectPreviousProfile(),
                  icon: const Icon(Icons.rotate_left),
                ),
                const SizedBox(width: 18),
                IconButton(
                  onPressed: () =>
                      ref.read(appFlowProvider.notifier).selectNextProfile(),
                  icon: const Icon(Icons.rotate_right),
                ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, '/doneness'),
              child: const Text('Confirm'),
            ),
          ],
        ),
      ),
    );
  }
}
