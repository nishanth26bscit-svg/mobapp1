class WaterStorageEstimate {
  const WaterStorageEstimate({
    required this.drinkingLiters,
    required this.hygieneLiters,
    required this.totalLiters,
  });

  final double drinkingLiters;
  final double hygieneLiters;
  final double totalLiters;
}

class WaterGuideStep {
  const WaterGuideStep({
    required this.title,
    required this.category,
    required this.detail,
  });

  final String title;
  final String category;
  final String detail;
}

class WaterPrepService {
  /// Calculates recommended household emergency water storage:
  /// - Drinking & cooking: 4 L per person per day
  /// - Hygiene & sanitation: 4 L per person per day (optional)
  static WaterStorageEstimate calculateStorage({
    required int people,
    required int days,
    required bool includeHygiene,
  }) {
    final drinking = people * days * 4.0;
    final hygiene = includeHygiene ? people * days * 4.0 : 0.0;
    return WaterStorageEstimate(
      drinkingLiters: drinking,
      hygieneLiters: hygiene,
      totalLiters: drinking + hygiene,
    );
  }

  static const List<WaterGuideStep> guides = [
    WaterGuideStep(
      title: 'Boiling (Most Reliable)',
      category: 'Purification',
      detail:
          'Bring clear water to a rolling boil for 1 full minute (3 minutes above 2,000 m elevation), then cool before storing.',
    ),
    WaterGuideStep(
      title: 'Unscented Household Bleach',
      category: 'Purification',
      detail:
          'Add 2 drops (0.1 mL) of unscented 5–6% sodium hypochlorite bleach per liter of clear water, stir, and wait 30 minutes.',
    ),
    WaterGuideStep(
      title: 'Filtration + UV-C Disinfection',
      category: 'Purification',
      detail:
          'Pass rainwater through a 5-micron sediment + carbon filter before UV-C treatment to remove turbidity and pathogens.',
    ),
    WaterGuideStep(
      title: 'Food-Grade Container Storage',
      category: 'Storage',
      detail:
          'Use sanitized HDPE (#2) or food-grade containers. Label with fill date and rotate stored tap water every 6 months.',
    ),
    WaterGuideStep(
      title: 'Cool, Dark Location',
      category: 'Storage',
      detail:
          'Store containers away from direct sunlight, heat sources, and chemicals (fuel, pesticides) to prevent leaching.',
    ),
  ];
}
