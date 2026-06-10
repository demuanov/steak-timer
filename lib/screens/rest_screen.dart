import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/app_flow_controller.dart';
import '../logic/cook_timer.dart';
import '../logic/time_format.dart';
import '../widgets/edge_progress_timer.dart';

class RestScreen extends ConsumerStatefulWidget {
  const RestScreen({super.key});

  @override
  ConsumerState<RestScreen> createState() => _RestScreenState();
}

class _RestScreenState extends ConsumerState<RestScreen> {
  late final ProviderSubscription<AppFlowState> _sub;

  @override
  void initState() {
    super.initState();
    _sub = ref.listenManual(appFlowProvider, (previous, next) {
      if (!mounted) return;
      if (next.stage == CookStage.complete) {
        Navigator.pushReplacementNamed(context, '/summary');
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
    final total = flow.totalForStage(flow.stage);
    final progress = total.inSeconds == 0
        ? 0.0
        : ((total.inSeconds - flow.remaining.inSeconds) / total.inSeconds)
            .clamp(0.0, 1.0);

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            final size = constraints.biggest.shortestSide;

            return Center(
              child: SizedBox.square(
                dimension: size - 6,
                child: EdgeProgressTimer(
                  progress: progress,
                  timeLabel: formatDuration(flow.remaining),
                  caption: 'REST',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
