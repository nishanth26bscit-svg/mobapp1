class ElectricalRule {
  const ElectricalRule({
    required this.title,
    required this.detail,
  });

  final String title;
  final String detail;
}

class ElectricalSafetyService {
  static const List<ElectricalRule> dos = [
    ElectricalRule(
      title: 'Keep one light switched on',
      detail: 'Leave a single lamp on so you know immediately when utility power is restored.',
    ),
    ElectricalRule(
      title: 'Use battery-powered flashlights',
      detail: 'Prefer LED flashlights or lanterns over candles to prevent fire hazards.',
    ),
    ElectricalRule(
      title: 'Test GFCI outlets monthly',
      detail: 'Verify ground-fault circuit interrupters trip and reset properly in wet areas.',
    ),
  ];

  static const List<ElectricalRule> donts = [
    ElectricalRule(
      title: 'Never touch electrical gear with wet hands',
      detail: 'Avoid breaker panels, outlets, or appliances while standing on damp floors.',
    ),
    ElectricalRule(
      title: 'Do not overload extension cords',
      detail: 'Never daisy-chain power strips or run high-draw heaters through light-duty cords.',
    ),
    ElectricalRule(
      title: 'Never backfeed a home outlet',
      detail: 'Do not plug a generator into a wall outlet—this can electrocute utility lineworkers.',
    ),
  ];

  static const List<ElectricalRule> surgeProtection = [
    ElectricalRule(
      title: 'Unplug sensitive electronics during outages',
      detail: 'Power restoration often causes voltage spikes that can damage TVs, routers, and PCs.',
    ),
    ElectricalRule(
      title: 'Use UL 1449 rated surge protectors',
      detail: 'Check the indicator light on surge strips and replace units after a major surge.',
    ),
    ElectricalRule(
      title: 'Wait 5–10 minutes after restoration',
      detail: 'Let grid voltage stabilize before reconnecting refrigerators, AC units, and pumps.',
    ),
  ];

  static const List<ElectricalRule> downedLines = [
    ElectricalRule(
      title: 'Stay at least 10 meters (35 ft) away',
      detail: 'Assume every downed wire is energized and lethal, even if it is not sparking.',
    ),
    ElectricalRule(
      title: 'Keep away from energized puddles & fences',
      detail: 'Electricity travels through wet ground, metal fences, and tree limbs touching lines.',
    ),
    ElectricalRule(
      title: 'Call 911 / utility emergency immediately',
      detail: 'If a line falls on your car, stay inside unless it catches fire—then jump clear with feet together.',
    ),
  ];

  static const List<ElectricalRule> generatorRules = [
    ElectricalRule(
      title: 'Run outdoors at least 6 meters (20 ft) away',
      detail: 'Point exhaust away from windows, doors, and vents to prevent carbon monoxide poisoning.',
    ),
    ElectricalRule(
      title: 'Use a licensed transfer switch',
      detail: 'Isolate your home from the utility grid before powering circuits from a generator.',
    ),
    ElectricalRule(
      title: 'Cool before refueling',
      detail: 'Turn off the generator and let the engine cool before adding fuel to avoid fire.',
    ),
  ];
}
