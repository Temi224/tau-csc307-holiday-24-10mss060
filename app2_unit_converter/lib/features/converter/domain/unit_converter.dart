enum UnitCategory { temperature, length, weight }

class UnitConverter {
  static const Map<UnitCategory, List<String>> units = {
    UnitCategory.temperature: ['Celsius', 'Fahrenheit'],
    UnitCategory.length: ['Metres', 'Centimetres', 'Feet'],
    UnitCategory.weight: ['Kilograms', 'Pounds'],
  };

  static double convert({
    required double value,
    required UnitCategory category,
    required String from,
    required String to,
  }) {
    if (from == to) return value;

    switch (category) {
      case UnitCategory.temperature:
        if (from == 'Celsius') return (value * 9 / 5) + 32;
        return (value - 32) * 5 / 9;

      case UnitCategory.length:
        final metres = switch (from) {
          'Centimetres' => value / 100,
          'Feet' => value * 0.3048,
          _ => value,
        };

        return switch (to) {
          'Centimetres' => metres * 100,
          'Feet' => metres / 0.3048,
          _ => metres,
        };

      case UnitCategory.weight:
        final kilograms = from == 'Pounds' ? value / 2.20462 : value;
        return to == 'Pounds' ? kilograms * 2.20462 : kilograms;
    }
  }
}
