import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/app_flow_controller.dart';
import '../logic/time_format.dart';
import '../models/doneness.dart';
import '../widgets/watch_page.dart';

class ReadyScreen extends ConsumerWidget {
  const ReadyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flow = ref.watch(appFlowProvider);
    final profile = flow.profile;
    final total = profile.sideOneDuration(flow.doneness) +
        profile.sideTwoDuration(flow.doneness);

    return WatchPage(
      title: 'Ready',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🔥', style: TextStyle(fontSize: 36)),
          const SizedBox(height: 8),
          Text('${profile.thicknessCm.toStringAsFixed(1)} cm'),
          Text(flow.doneness.label),
          Text('Total ${formatDuration(total)}'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              ref.read(appFlowProvider.notifier).startCooking();
              Navigator.pushReplacementNamed(context, '/cooking');
            },
            child: const Text('Start'),
          ),
        ],
      ),
    );
  }
}
