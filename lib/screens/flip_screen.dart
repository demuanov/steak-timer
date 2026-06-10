import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/app_flow_controller.dart';
import '../logic/cook_timer.dart';
import '../widgets/watch_page.dart';

class FlipScreen extends ConsumerStatefulWidget {
  const FlipScreen({super.key});

  @override
  ConsumerState<FlipScreen> createState() => _FlipScreenState();
}

class _FlipScreenState extends ConsumerState<FlipScreen> {
  late final ProviderSubscription<AppFlowState> _sub;

  @override
  void initState() {
    super.initState();
    _sub = ref.listenManual(appFlowProvider, (previous, next) {
      if (!mounted) return;
      if (next.stage == CookStage.cookingSide2) {
        Navigator.pushReplacementNamed(context, '/cooking');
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
    return WatchPage(
      canPop: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🔄', style: TextStyle(fontSize: 38)),
          const SizedBox(height: 8),
          const Text('FLIP NOW', style: TextStyle(fontSize: 25)),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => ref.read(appFlowProvider.notifier).confirmFlip(),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
}
