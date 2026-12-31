class PreparationItem {
  const PreparationItem({
    required this.id,
    required this.title,
    required this.detail,
  });

  final String id;
  final String title;
  final String detail;
}

class PreparationPhase {
  const PreparationPhase({
    required this.phaseLabel,
    required this.title,
    required this.items,
  });

  final String phaseLabel;
  final String title;
  final List<PreparationItem> items;
}

class PreparationGuideService {
  static const List<PreparationPhase> phases = [
    PreparationPhase(
      phaseLabel: 'Phase 1 • 72 Hours Before',
      title: 'Stock & Backup Readiness',
      items: [
        PreparationItem(
          id: 'p1-water',
          title: 'Store 4 L of drinking water per person per day',
          detail: 'Fill clean food-grade containers and verify rainwater tank levels.',
        ),
        PreparationItem(
          id: 'p1-power',
          title: 'Charge power banks, UPS units, and lanterns',
          detail: 'Keep backup batteries at 100% and test flashlight cells.',
        ),
        PreparationItem(
          id: 'p1-kit',
          title: 'Verify first-aid kit and prescription medications',
          detail: 'Ensure a 7-day supply of essential medicines and bandages.',
        ),
      ],
    ),
    PreparationPhase(
      phaseLabel: 'Phase 2 • 24 Hours Before',
      title: 'Home & Grid Protection',
      items: [
        PreparationItem(
          id: 'p2-fridge',
          title: 'Set refrigerator & freezer to coldest settings',
          detail: 'Freeze water jugs to help keep food cold longer if power drops.',
        ),
        PreparationItem(
          id: 'p2-surge',
          title: 'Unplug non-essential sensitive electronics',
          detail: 'Protect TVs, routers, and appliances from restoration surges.',
        ),
        PreparationItem(
          id: 'p2-gutter',
          title: 'Clear gutters and check first-flush diverters',
          detail: 'Ensure storm runoff flows cleanly into storage without overflow.',
        ),
      ],
    ),
    PreparationPhase(
      phaseLabel: 'Phase 3 • During Outage',
      title: 'Safety & Conservation',
      items: [
        PreparationItem(
          id: 'p3-fridge-closed',
          title: 'Keep refrigerator and freezer doors closed',
          detail: 'A closed fridge stays cold ~4 hours; a full freezer ~48 hours.',
        ),
        PreparationItem(
          id: 'p3-generator',
          title: 'Operate generators outdoors at least 6 m from windows',
          detail: 'Never run fuel generators indoors or in garages due to CO risk.',
        ),
        PreparationItem(
          id: 'p3-updates',
          title: 'Monitor utility alerts on battery radio or phone',
          detail: 'Use low-power mode to preserve phone battery for emergencies.',
        ),
      ],
    ),
    PreparationPhase(
      phaseLabel: 'Phase 4 • After Restoration',
      title: 'Recovery & Inspection',
      items: [
        PreparationItem(
          id: 'p4-food',
          title: 'Check perishable food temperatures',
          detail: 'Discard items held above 4°C (40°F) for more than 2 hours.',
        ),
        PreparationItem(
          id: 'p4-reconnect',
          title: 'Reconnect appliances gradually',
          detail: 'Wait 5–10 minutes after power stabilizes before plugging in heavy loads.',
        ),
        PreparationItem(
          id: 'p4-restock',
          title: 'Restock used supplies and recharge batteries',
          detail: 'Reset your emergency kit so it is ready for the next event.',
        ),
      ],
    ),
  ];
}
