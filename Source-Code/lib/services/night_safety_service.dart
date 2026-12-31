class NightSafetyTip {
  const NightSafetyTip({
    required this.title,
    required this.detail,
  });

  final String title;
  final String detail;
}

class NightSafetyService {
  static const List<NightSafetyTip> safeLighting = [
    NightSafetyTip(
      title: 'Battery LED nightlights in hallways',
      detail: 'Place low-glare, motion-activated LED lights along bedroom-to-bathroom paths.',
    ),
    NightSafetyTip(
      title: 'Keep a bedside flashlight or headlamp',
      detail: 'Store a charged LED flashlight within arm\'s reach of every bed.',
    ),
    NightSafetyTip(
      title: 'Avoid open-flame candles',
      detail: 'Never leave candles burning unattended or near curtains, bedding, or pets.',
    ),
  ];

  static const List<NightSafetyTip> fallPrevention = [
    NightSafetyTip(
      title: 'Clear floor pathways before dark',
      detail: 'Move shoes, bags, cords, and loose throw rugs out of walking lanes.',
    ),
    NightSafetyTip(
      title: 'Wear non-slip footwear',
      detail: 'Keep sturdy slippers or shoes with grip soles next to the bed.',
    ),
    NightSafetyTip(
      title: 'Mark stairs & steps',
      detail: 'Use reflective tape or a dedicated LED puck light at the top and bottom of stairs.',
    ),
  ];

  static const List<NightSafetyTip> bedtimeSecurity = [
    NightSafetyTip(
      title: 'Verify doors & ground-floor windows',
      detail: 'Check deadbolts, sliding-door bars, and garage doors manually if smart locks are offline.',
    ),
    NightSafetyTip(
      title: 'Test battery smoke & CO alarms',
      detail: 'Ensure smoke and carbon monoxide detectors have fresh backup batteries.',
    ),
    NightSafetyTip(
      title: 'Keep phone & whistle bedside',
      detail: 'Leave your phone on a power bank in Low Power Mode with emergency alerts enabled.',
    ),
  ];
}
