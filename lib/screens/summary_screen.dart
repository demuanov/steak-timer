import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/app_flow_controller.dart';
import '../logic/time_format.dart';
import '../models/doneness.dart';
import '../widgets/watch_page.dart';

class SummaryScreen extends ConsumerWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flow = ref.watch(appFlowProvider);
    final profile = flow.profile;

    return WatchPage(
      title: 'Summary',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Thickness: ${profile.thicknessCm.toStringAsFixed(1)} cm'),
          Text('Doneness: ${flow.doneness.label}'),
          Text('Side 1: ${formatDuration(flow.sideOneDuration)}'),
          Text('Side 2: ${formatDuration(flow.sideTwoDuration)}'),
          Text('Rest: ${formatDuration(flow.restDuration)}'),
          Text('Total: ${formatDuration(flow.totalCookDuration)}'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              ref.read(appFlowProvider.notifier).resetToIdle();
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              );
            },
            child: const Text('Finish'),
          ),
        ],
      ),
    );
  }
}
