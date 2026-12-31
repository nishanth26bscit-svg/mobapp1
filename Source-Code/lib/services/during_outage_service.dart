class OutageResponseStep {
  const OutageResponseStep({
    required this.timeframe,
    required this.title,
    required this.actions,
  });

  final String timeframe;
  final String title;
  final List<String> actions;
}

class DuringOutageService {
  static const List<OutageResponseStep> timeline = [
    OutageResponseStep(
      timeframe: '0–5 Minutes',
      title: 'Immediate Safety & Assessment',
      actions: [
        'Stay calm and switch on battery-powered LED flashlights or lanterns (avoid candles).',
        'Check if neighbors or street lights are out to determine if the outage is local or grid-wide.',
        'Check your home breaker panel for a tripped main breaker.',
      ],
    ),
    OutageResponseStep(
      timeframe: '5–30 Minutes',
      title: 'Protect Electronics & Preserve Cold',
      actions: [
        'Unplug TVs, computers, and sensitive appliances to protect against restoration surges.',
        'Leave one lamp switched ON so you notice immediately when power returns.',
        'Keep refrigerator and freezer doors closed to preserve cold air.',
      ],
    ),
    OutageResponseStep(
      timeframe: '30 Min – 4 Hours',
      title: 'Report, Communicate & Conserve',
      actions: [
        'Report the outage to your electric utility via app, SMS, or phone.',
        'Enable Low Power Mode on phones and switch to battery radio for updates.',
        'If using a generator, place it outdoors ≥6 m (20 ft) from windows and doors.',
      ],
    ),
    OutageResponseStep(
      timeframe: '4+ Hours (Extended)',
      title: 'Sustain & Monitor',
      actions: [
        'Move perishables to an insulated cooler with ice packs if the outage exceeds 4 hours.',
        'Check on elderly neighbors, children, and medical equipment battery levels.',
        'Stay hydrated and dress in layers or move to the coolest floor depending on weather.',
      ],
    ),
  ];
}
