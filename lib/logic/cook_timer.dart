enum CookStage {
  idle,
  cookingSide1,
  flipAlert,
  cookingSide2,
  done,
  resting,
  complete,
}

class CookTimerState {
  const CookTimerState({
    required this.stage,
    required this.remaining,
    this.sideIndex = 0,
  });

  final CookStage stage;
  final Duration remaining;
  final int sideIndex;
}
