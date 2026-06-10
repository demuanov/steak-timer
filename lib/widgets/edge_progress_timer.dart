import 'dart:math' as math;

import 'package:flutter/material.dart';

class EdgeProgressTimer extends StatelessWidget {
  const EdgeProgressTimer({
    required this.progress,
    required this.timeLabel,
    this.caption,
    super.key,
  });

  final double progress;
  final String timeLabel;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final normalizedProgress = progress.clamp(0.0, 1.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = math.min(constraints.maxWidth, constraints.maxHeight);

        return SizedBox.square(
          dimension: size,
          child: CustomPaint(
            painter: _EdgeProgressPainter(progress: normalizedProgress),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    timeLabel,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (caption != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      caption!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(letterSpacing: 1.1),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _EdgeProgressPainter extends CustomPainter {
  const _EdgeProgressPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 16.0;
    const inset = strokeWidth / 2;
    final rect = const Offset(inset, inset) &
        Size(size.width - strokeWidth, size.height - strokeWidth);

    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = Colors.white.withValues(alpha: 0.16);

    final progressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = _colorForProgress(progress);

    canvas.drawArc(rect, 0, math.pi * 2, false, trackPaint);
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * progress,
      false,
      progressPaint,
    );
  }

  Color _colorForProgress(double value) {
    if (value < 0.25) return Colors.greenAccent;
    if (value < 0.5) return Colors.yellowAccent;
    if (value < 0.75) return Colors.orangeAccent;
    return Colors.redAccent;
  }

  @override
  bool shouldRepaint(_EdgeProgressPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
