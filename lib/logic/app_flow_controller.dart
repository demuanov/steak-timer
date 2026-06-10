import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/steak_config.dart';
import '../models/default_profiles.dart';
import '../models/doneness.dart';
import '../models/steak_profile.dart';
import '../services/watch_alarm_service.dart';
import 'cook_timer.dart';

class AppFlowState {
  const AppFlowState({
    required this.profileIndex,
    required this.doneness,
    required this.stage,
    required this.remaining,
    required this.sideOneDuration,
    required this.sideTwoDuration,
    required this.restDuration,
  });

  factory AppFlowState.initial() {
    return const AppFlowState(
      profileIndex: 1,
      doneness: Doneness.mediumRare,
      stage: CookStage.idle,
      remaining: Duration.zero,
      sideOneDuration: Duration.zero,
      sideTwoDuration: Duration.zero,
      restDuration: Duration.zero,
    );
  }

  final int profileIndex;
  final Doneness doneness;
  final CookStage stage;
  final Duration remaining;
  final Duration sideOneDuration;
  final Duration sideTwoDuration;
  final Duration restDuration;

  SteakProfile get profile => defaultProfiles[profileIndex];

  Duration get totalCookDuration => sideOneDuration + sideTwoDuration;

  Duration totalForStage(CookStage stage) {
    switch (stage) {
      case CookStage.cookingSide1:
        return sideOneDuration;
      case CookStage.cookingSide2:
        return sideTwoDuration;
      case CookStage.resting:
        return restDuration;
      default:
        return Duration.zero;
    }
  }

  AppFlowState copyWith({
    int? profileIndex,
    Doneness? doneness,
    CookStage? stage,
    Duration? remaining,
    Duration? sideOneDuration,
    Duration? sideTwoDuration,
    Duration? restDuration,
  }) {
    return AppFlowState(
      profileIndex: profileIndex ?? this.profileIndex,
      doneness: doneness ?? this.doneness,
      stage: stage ?? this.stage,
      remaining: remaining ?? this.remaining,
      sideOneDuration: sideOneDuration ?? this.sideOneDuration,
      sideTwoDuration: sideTwoDuration ?? this.sideTwoDuration,
      restDuration: restDuration ?? this.restDuration,
    );
  }
}

class AppFlowController extends StateNotifier<AppFlowState> {
  AppFlowController() : super(AppFlowState.initial());

  Timer? _ticker;
  DateTime? _deadline;

  void selectNextProfile() {
    if (!_isConfigStage) return;
    final nextIndex = (state.profileIndex + 1) % defaultProfiles.length;
    state = state.copyWith(profileIndex: nextIndex);
  }

  void selectPreviousProfile() {
    if (!_isConfigStage) return;
    final nextIndex = (state.profileIndex - 1 + defaultProfiles.length) %
        defaultProfiles.length;
    state = state.copyWith(profileIndex: nextIndex);
  }

  void selectNextDoneness() {
    if (!_isConfigStage) return;
    const all = Doneness.values;
    final nextIndex = (all.indexOf(state.doneness) + 1) % all.length;
    state = state.copyWith(doneness: all[nextIndex]);
  }

  void selectPreviousDoneness() {
    if (!_isConfigStage) return;
    const all = Doneness.values;
    final nextIndex =
        (all.indexOf(state.doneness) - 1 + all.length) % all.length;
    state = state.copyWith(doneness: all[nextIndex]);
  }

  void startCooking() {
    _stopTicker();

    final profile = state.profile;
    final sideOne = profile.sideOneDuration(state.doneness);
    final sideTwo = profile.sideTwoDuration(state.doneness);
    final rest = SteakConfig.restDurationForThickness(profile.thicknessCm);

    state = state.copyWith(
      stage: CookStage.cookingSide1,
      sideOneDuration: sideOne,
      sideTwoDuration: sideTwo,
      restDuration: rest,
      remaining: sideOne,
    );

    final flipAt = DateTime.now().add(sideOne);
    unawaited(WatchAlarmService.scheduleFlipAlarm(flipAt));
    _startTicker(duration: sideOne, onComplete: _goToFlipAlert);
  }

  void confirmFlip() {
    if (state.stage != CookStage.flipAlert) return;
    unawaited(WatchAlarmService.cancelFlipAlarm());
    state = state.copyWith(
      stage: CookStage.cookingSide2,
      remaining: state.sideTwoDuration,
    );
    _startTicker(duration: state.sideTwoDuration, onComplete: _goToDone);
  }

  void acknowledgeDoneAndStartRest() {
    if (state.stage != CookStage.done) return;
    state =
        state.copyWith(stage: CookStage.resting, remaining: state.restDuration);
    _startTicker(duration: state.restDuration, onComplete: _goToComplete);
  }

  void resetToIdle() {
    _stopTicker();
    unawaited(WatchAlarmService.cancelFlipAlarm());
    state = state.copyWith(stage: CookStage.idle, remaining: Duration.zero);
  }

  bool get _isConfigStage =>
      state.stage == CookStage.idle || state.stage == CookStage.complete;

  void _goToFlipAlert() {
    _stopTicker();
    unawaited(WatchAlarmService.cancelFlipAlarm());
    state =
        state.copyWith(stage: CookStage.flipAlert, remaining: Duration.zero);
  }

  void _goToDone() {
    _stopTicker();
    state = state.copyWith(stage: CookStage.done, remaining: Duration.zero);
  }

  void _goToComplete() {
    _stopTicker();
    state = state.copyWith(stage: CookStage.complete, remaining: Duration.zero);
  }

  void _startTicker({
    required Duration duration,
    required void Function() onComplete,
  }) {
    _stopTicker();
    _deadline = DateTime.now().add(duration);
    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      final deadline = _deadline;
      if (deadline == null) return;

      final next = deadline.difference(DateTime.now());
      if (next <= Duration.zero) {
        onComplete();
        return;
      }
      state = state.copyWith(remaining: next);
    });
  }

  void _stopTicker() {
    _ticker?.cancel();
    _ticker = null;
    _deadline = null;
  }

  @override
  void dispose() {
    _stopTicker();
    super.dispose();
  }
}

final appFlowProvider = StateNotifierProvider<AppFlowController, AppFlowState>(
  (ref) => AppFlowController(),
);
