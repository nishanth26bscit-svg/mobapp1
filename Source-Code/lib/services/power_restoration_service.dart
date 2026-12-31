class RestorationStep {
  const RestorationStep({
    required this.id,
    required this.title,
    required this.detail,
  });

  final String id;
  final String title;
  final String detail;
}

class PowerRestorationService {
  static const List<RestorationStep> applianceReconnection = [
    RestorationStep(
      id: 'ar-1',
      title: 'Wait 5–10 minutes for voltage to stabilize',
      detail: 'Avoid plugging in sensitive electronics immediately when lights flicker back on.',
    ),
    RestorationStep(
      id: 'ar-2',
      title: 'Reconnect heavy appliances one at a time',
      detail: 'Start with refrigerator/freezer, then HVAC/water heater, spacing each by a few minutes.',
    ),
    RestorationStep(
      id: 'ar-3',
      title: 'Check surge protectors & GFCI outlets',
      detail: 'Reset tripped GFCI outlets and replace any surge strip with a fault indicator.',
    ),
    RestorationStep(
      id: 'ar-4',
      title: 'Shut down & disconnect backup generator',
      detail: 'Turn off the generator, switch transfer switch back to utility, and let engine cool.',
    ),
  ];

  static const List<RestorationStep> restockingSteps = [
    RestorationStep(
      id: 'rs-1',
      title: 'Inspect & discard spoiled perishables',
      detail: 'Discard fridge items held above 4°C (40°F) for 2+ hours; check freezer ice crystals.',
    ),
    RestorationStep(
      id: 'rs-2',
      title: 'Recharge all power banks, UPS & lanterns',
      detail: 'Top up every backup battery to 100% and replace any depleted AA/AAA cells.',
    ),
    RestorationStep(
      id: 'rs-3',
      title: 'Replenish drinking water & non-perishables',
      detail: 'Sanitize and refill water containers and restock canned food, snacks, and first-aid items.',
    ),
    RestorationStep(
      id: 'rs-4',
      title: 'Refill fuel & update emergency notes',
      detail: 'Safely top up stabilized generator fuel and log any gaps discovered during the outage.',
    ),
  ];
}
