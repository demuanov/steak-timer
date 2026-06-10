import '../models/doneness.dart';

class SteakConfig {
  static final Map<double, Map<Doneness, Duration>> totalCookTimes = {
    1.0: {
      Doneness.test59: const Duration(seconds: 6),
      Doneness.rare: const Duration(seconds: 6),
      Doneness.mediumRare: const Duration(seconds: 6),
      Doneness.medium: const Duration(seconds: 6),
      Doneness.wellDone: const Duration(seconds: 6),
    },
    2.0: {
      Doneness.test59: const Duration(seconds: 6),
      Doneness.rare: const Duration(minutes: 3, seconds: 30),
      Doneness.mediumRare: const Duration(minutes: 4, seconds: 15),
      Doneness.medium: const Duration(minutes: 5),
      Doneness.wellDone: const Duration(minutes: 6, seconds: 30),
    },
    2.5: {
      Doneness.test59: const Duration(seconds: 6),
      Doneness.rare: const Duration(minutes: 5),
      Doneness.mediumRare: const Duration(minutes: 6),
      Doneness.medium: const Duration(minutes: 7),
      Doneness.wellDone: const Duration(minutes: 9),
    },
    4.0: {
      Doneness.test59: const Duration(seconds: 6),
      Doneness.rare: const Duration(minutes: 14),
      Doneness.mediumRare: const Duration(minutes: 17),
      Doneness.medium: const Duration(minutes: 20),
      Doneness.wellDone: const Duration(minutes: 26),
    },
  };

  static Duration restDurationForThickness(double thicknessCm) {
    final seconds = (thicknessCm * 1.5 * 60).round();
    final minSeconds = const Duration(minutes: 2).inSeconds;
    return Duration(seconds: seconds < minSeconds ? minSeconds : seconds);
  }
}
