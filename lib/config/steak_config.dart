import '../models/doneness.dart';

class SteakConfig {
  static const Map<double, Map<Doneness, Duration>> totalCookTimes = {
    2.0: {
      Doneness.rare: Duration(minutes: 3, seconds: 30),
      Doneness.mediumRare: Duration(minutes: 4, seconds: 15),
      Doneness.medium: Duration(minutes: 5),
      Doneness.wellDone: Duration(minutes: 6, seconds: 30),
    },
    2.5: {
      Doneness.rare: Duration(minutes: 5),
      Doneness.mediumRare: Duration(minutes: 6),
      Doneness.medium: Duration(minutes: 7),
      Doneness.wellDone: Duration(minutes: 9),
    },
    4.0: {
      Doneness.rare: Duration(minutes: 14),
      Doneness.mediumRare: Duration(minutes: 17),
      Doneness.medium: Duration(minutes: 20),
      Doneness.wellDone: Duration(minutes: 26),
    },
  };

  static Duration restDurationForThickness(double thicknessCm) {
    final seconds = (thicknessCm * 1.5 * 60).round();
    final minSeconds = const Duration(minutes: 2).inSeconds;
    return Duration(seconds: seconds < minSeconds ? minSeconds : seconds);
  }
}
