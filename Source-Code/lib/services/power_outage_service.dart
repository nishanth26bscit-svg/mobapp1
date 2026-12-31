class OutageType {
  const OutageType({
    required this.name,
    required this.duration,
    required this.description,
  });

  final String name;
  final String duration;
  final String description;
}

class OutageCause {
  const OutageCause({
    required this.title,
    required this.summary,
    required this.mitigation,
  });

  final String title;
  final String summary;
  final String mitigation;
}

class GlossaryTerm {
  const GlossaryTerm({
    required this.term,
    required this.definition,
  });

  final String term;
  final String definition;
}

class PowerOutageService {
  static const List<OutageType> types = [
    OutageType(
      name: 'Blackout',
      duration: 'Minutes to days',
      description:
          'Complete loss of electrical power to an area caused by grid faults, storm damage, or equipment failure.',
    ),
    OutageType(
      name: 'Brownout',
      duration: 'Minutes to hours',
      description:
          'Intentional or unintentional drop in voltage on the power grid, causing lights to dim and motors to run slower.',
    ),
    OutageType(
      name: 'Rolling Blackout',
      duration: '1 to 4 hours per zone',
      description:
          'Planned, rotating power cuts implemented by utilities when electricity demand exceeds available supply.',
    ),
    OutageType(
      name: 'Momentary Outage',
      duration: 'Seconds',
      description:
          'Brief interruption (usually under 1 minute) when automated reclosers clear a temporary line fault.',
    ),
  ];

  static const List<OutageCause> commonCauses = [
    OutageCause(
      title: 'Severe Weather',
      summary: 'High winds, lightning, ice, and flooding knock down overhead lines or flood substations.',
      mitigation: 'Keep backup batteries charged and unplug sensitive electronics before storms.',
    ),
    OutageCause(
      title: 'Tree & Vegetation Contact',
      summary: 'Overgrown branches fall onto distribution lines during wind or heavy rain.',
      mitigation: 'Report encroaching limbs near service drops to your local utility.',
    ),
    OutageCause(
      title: 'Grid Overload & Peak Demand',
      summary: 'Extreme heat or cold drives heavy HVAC usage, straining transformers and feeders.',
      mitigation: 'Shift high-draw appliances (laundry, EV charging) to off-peak hours.',
    ),
    OutageCause(
      title: 'Equipment Failure',
      summary: 'Aging transformers, blown fuses, or underground cable faults interrupt local circuits.',
      mitigation: 'Use surge protectors to guard appliances during restoration.',
    ),
    OutageCause(
      title: 'Vehicle Collisions & Wildlife',
      summary: 'Accidents hitting utility poles or animals shorting substation equipment.',
      mitigation: 'Maintain an emergency kit with flashlights and offline contact numbers.',
    ),
  ];

  static const List<GlossaryTerm> glossary = [
    GlossaryTerm(
      term: 'Substation',
      definition: 'Facility that steps down high-voltage transmission power to lower distribution voltages.',
    ),
    GlossaryTerm(
      term: 'Transformer',
      definition: 'Device that raises or lowers AC voltage between transmission, distribution, and home service.',
    ),
    GlossaryTerm(
      term: 'Recloser',
      definition: 'Automated circuit switch that briefly opens and re-closes to clear temporary faults like tree branches.',
    ),
    GlossaryTerm(
      term: 'Load Shedding',
      definition: 'Deliberate reduction of electricity demand by disconnecting selected circuits to prevent grid collapse.',
    ),
    GlossaryTerm(
      term: 'Transfer Switch',
      definition: 'Switch that safely isolates a home from the utility grid when running a backup generator.',
    ),
    GlossaryTerm(
      term: 'UPS (Uninterruptible Power Supply)',
      definition: 'Battery backup unit providing instant short-term power to critical devices during an outage.',
    ),
  ];
}
