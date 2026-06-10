import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logic/app_flow_controller.dart';
import '../logic/cook_timer.dart';
import '../logic/time_format.dart';
import '../widgets/edge_progress_timer.dart';

class CookingScreen extends ConsumerStatefulWidget {
  const CookingScreen({super.key});

  @override
  ConsumerState<CookingScreen> createState() => _CookingScreenState();
}

class _CookingScreenState extends ConsumerState<CookingScreen> {
  late final ProviderSubscription<AppFlowState> _sub;

  @override
  void initState() {
    super.initState();
    _sub = ref.listenManual(appFlowProvider, (previous, next) {
      if (!mounted) return;
      if (next.stage == CookStage.flipAlert) {
        Navigator.pushReplacementNamed(context, '/flip');
      }
      if (next.stage == CookStage.done) {
        Navigator.pushReplacementNamed(context, '/done');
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
                  caption: flow.stage == CookStage.cookingSide1
                      ? 'SIDE 1 · FLIP'
                      : 'SIDE 2 · DONE',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
