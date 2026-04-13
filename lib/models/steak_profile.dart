import 'doneness.dart';

abstract class SteakProfile {
  String get name;
  double get thicknessCm;

  Duration sideOneDuration(Doneness doneness);
  Duration sideTwoDuration(Doneness doneness);
}
