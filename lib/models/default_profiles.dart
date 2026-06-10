import '../config/steak_config.dart';
import 'doneness.dart';
import 'steak_profile.dart';

class DefaultSteakProfile implements SteakProfile {
  DefaultSteakProfile({required this.name, required this.thicknessCm});

  @override
  final String name;

  @override
  final double thicknessCm;

  @override
  Duration sideOneDuration(Doneness doneness) {
    final total = SteakConfig.totalCookTimes[thicknessCm]?[doneness] ??
        const Duration(minutes: 6);
    return Duration(seconds: (total.inSeconds * 0.55).round());
  }

  @override
  Duration sideTwoDuration(Doneness doneness) {
    final total = SteakConfig.totalCookTimes[thicknessCm]?[doneness] ??
        const Duration(minutes: 6);
    return total - sideOneDuration(doneness);
  }
}

final List<SteakProfile> defaultProfiles = [
  DefaultSteakProfile(name: 'Test', thicknessCm: 1.0),
  DefaultSteakProfile(name: 'Thin', thicknessCm: 2.0),
  DefaultSteakProfile(name: 'Regular', thicknessCm: 2.5),
  DefaultSteakProfile(name: 'Thick', thicknessCm: 4.0),
];
