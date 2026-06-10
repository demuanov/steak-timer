enum Doneness { test59, rare, mediumRare, medium, wellDone }

extension DonenessDisplay on Doneness {
  String get label {
    switch (this) {
      case Doneness.test59:
        return 'Test 59C';
      case Doneness.rare:
        return 'Rare';
      case Doneness.mediumRare:
        return 'Medium Rare';
      case Doneness.medium:
        return 'Medium';
      case Doneness.wellDone:
        return 'Well Done';
    }
  }

  String get targetTemp {
    switch (this) {
      case Doneness.test59:
        return '59C / test';
      case Doneness.rare:
        return '52C / 125F';
      case Doneness.mediumRare:
        return '57C / 135F';
      case Doneness.medium:
        return '63C / 145F';
      case Doneness.wellDone:
        return '71C / 160F';
    }
  }
}
