class BatterySaverTip {
  const BatterySaverTip({
    required this.title,
    required this.impact,
    required this.detail,
  });

  final String title;
  final String impact;
  final String detail;
}

class ChargingSource {
  const ChargingSource({
    required this.name,
    required this.capacity,
    required this.phoneCharges,
    required this.notes,
  });

  final String name;
  final String capacity;
  final String phoneCharges;
  final String notes;
}

class MobileChargingService {
  static const List<BatterySaverTip> batterySaverTips = [
    BatterySaverTip(
      title: 'Enable Low Power / Battery Saver Mode',
      impact: 'High savings',
      detail: 'Throttles background sync, reduces CPU speed, and dims display automatically.',
    ),
    BatterySaverTip(
      title: 'Lower screen brightness & timeout',
      impact: 'High savings',
      detail: 'Set brightness below 30% and auto-lock to 30 seconds; use dark mode on OLED screens.',
    ),
    BatterySaverTip(
      title: 'Use Airplane Mode when signal is weak',
      impact: 'Medium–High',
      detail: 'Searching for distant cell towers drains battery rapidly; toggle Airplane Mode between check-ins.',
    ),
    BatterySaverTip(
      title: 'Disable Wi-Fi, Bluetooth & GPS when idle',
      impact: 'Medium',
      detail: 'Turn off radios you are not actively using and close background navigation or streaming apps.',
    ),
  ];

  static const List<ChargingSource> chargingSources = [
    ChargingSource(
      name: 'Compact Power Bank',
      capacity: '10,000 mAh (37 Wh)',
      phoneCharges: '~2 full charges',
      notes: 'Pocket-sized; ideal for 1–2 days of emergency phone use.',
    ),
    ChargingSource(
      name: 'High-Capacity Power Bank',
      capacity: '20,000 mAh (74 Wh)',
      phoneCharges: '~4–5 full charges',
      notes: 'Supports USB-C PD fast charging for phones and small lanterns.',
    ),
    ChargingSource(
      name: 'Car 12V USB Adapter',
      capacity: 'Vehicle battery (while idling)',
      phoneCharges: 'Unlimited (fuel-dependent)',
      notes: 'Never idle a vehicle inside a closed garage due to CO risk.',
    ),
    ChargingSource(
      name: 'Foldable Solar Panel (20W)',
      capacity: '20W peak USB output',
      phoneCharges: '1–2 charges / sunny day',
      notes: 'Best used to top up a power bank rather than charging a phone directly.',
    ),
    ChargingSource(
      name: 'Portable Power Station (500 Wh)',
      capacity: '500 Wh LiFePO4',
      phoneCharges: '~35–40 full charges',
      notes: 'Can also power routers, LED lamps, and small medical devices.',
    ),
    ChargingSource(
      name: 'Hand-Crank Emergency Radio',
      capacity: '2,000–4,000 mAh internal',
      phoneCharges: 'Emergency call boost',
      notes: '1 minute of cranking typically yields ~5–10 minutes of talk time.',
    ),
  ];
}
