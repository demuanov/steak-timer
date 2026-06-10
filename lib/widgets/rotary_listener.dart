import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:wearable_rotary/wearable_rotary.dart';

class RotaryListener extends StatefulWidget {
  const RotaryListener({
    required this.child,
    required this.onClockwise,
    required this.onCounterClockwise,
    super.key,
  });

  final Widget child;
  final VoidCallback onClockwise;
  final VoidCallback onCounterClockwise;

  @override
  State<RotaryListener> createState() => _RotaryListenerState();
}

class _RotaryListenerState extends State<RotaryListener> {
  StreamSubscription<RotaryEvent>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = rotaryEvents.listen((event) {
      if (!mounted) return;

      switch (event.direction) {
        case RotaryDirection.clockwise:
          widget.onClockwise();
        case RotaryDirection.counterClockwise:
          widget.onCounterClockwise();
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
