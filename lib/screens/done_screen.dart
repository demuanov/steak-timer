import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/app_flow_controller.dart';
import '../logic/cook_timer.dart';
import '../logic/time_format.dart';
import '../widgets/watch_page.dart';

class DoneScreen extends ConsumerStatefulWidget {
  const DoneScreen({super.key});

  @override
  ConsumerState<DoneScreen> createState() => _DoneScreenState();
}

class _DoneScreenState extends ConsumerState<DoneScreen> {
  late final ProviderSubscription<AppFlowState> _sub;

  @override
  void initState() {
    super.initState();
    _sub = ref.listenManual(appFlowProvider, (previous, next) {
      if (!mounted) return;
      if (next.stage == CookStage.resting) {
        Navigator.pushReplacementNamed(context, '/rest');
      }
    });
  }

  @override
  void dispose() {
    _sub.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final flow = ref.watch(appFlowProvider);

    return WatchPage(
      canPop: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('DONE', style: TextStyle(fontSize: 30)),
          const SizedBox(height: 8),
          Text('Rest ${formatDuration(flow.restDuration)}'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => ref
                .read(appFlowProvider.notifier)
                .acknowledgeDoneAndStartRest(),
            child: const Text('Start rest'),
          ),
        ],
      ),
    );
  }
}
