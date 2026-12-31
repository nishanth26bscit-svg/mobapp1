class WeatherChecklistItem {
  const WeatherChecklistItem({
    required this.id,
    required this.title,
    required this.detail,
  });

  final String id;
  final String title;
  final String detail;
}

class WeatherScenario {
  const WeatherScenario({
    required this.id,
    required this.name,
    required this.items,
  });

  final String id;
  final String name;
  final List<WeatherChecklistItem> items;
}

class WeatherPrepService {
  static const List<WeatherScenario> scenarios = [
    WeatherScenario(
      id: 'storms',
      name: 'Storms',
      items: [
        WeatherChecklistItem(
          id: 'st-1',
          title: 'Clear gutters & downspouts',
          detail: 'Remove leaves and debris so heavy rain drains without overflowing.',
        ),
        WeatherChecklistItem(
          id: 'st-2',
          title: 'Secure outdoor furniture & bins',
          detail: 'Bring in or tie down loose items that could blow away in gusts.',
        ),
        WeatherChecklistItem(
          id: 'st-3',
          title: 'Unplug sensitive electronics',
          detail: 'Protect routers, TVs, and PCs from lightning and grid surges.',
        ),
      ],
    ),
    WeatherScenario(
      id: 'heatwaves',
      name: 'Heatwaves',
      items: [
        WeatherChecklistItem(
          id: 'hw-1',
          title: 'Stock extra drinking water & electrolytes',
          detail: 'Store at least 4–6 L per person per day in a cool, shaded area.',
        ),
        WeatherChecklistItem(
          id: 'hw-2',
          title: 'Close blinds & curtains on sun-facing windows',
          detail: 'Block direct solar heat gain during peak afternoon hours.',
        ),
        WeatherChecklistItem(
          id: 'hw-3',
          title: 'Charge battery fans & locate cooling centers',
          detail: 'Prepare damp cooling cloths and identify nearby air-conditioned shelters.',
        ),
      ],
    ),
    WeatherScenario(
      id: 'cold-snaps',
      name: 'Cold Snaps',
      items: [
        WeatherChecklistItem(
          id: 'cs-1',
          title: 'Insulate exposed pipes & outdoor taps',
          detail: 'Wrap pipes with foam sleeves and drip faucets slightly if freezing threatens.',
        ),
        WeatherChecklistItem(
          id: 'cs-2',
          title: 'Prepare layered thermal blankets',
          detail: 'Gather wool/fleece layers and designate one small, well-insulated room.',
        ),
        WeatherChecklistItem(
          id: 'cs-3',
          title: 'Test CO alarms before using backup heat',
          detail: 'Never use gas ovens or outdoor grills indoors for heating.',
        ),
      ],
    ),
    WeatherScenario(
      id: 'cyclones',
      name: 'Cyclones',
      items: [
        WeatherChecklistItem(
          id: 'cy-1',
          title: 'Reinforce windows & trim nearby branches',
          detail: 'Close storm shutters and clear dead limbs near roof lines.',
        ),
        WeatherChecklistItem(
          id: 'cy-2',
          title: 'Fill bathtubs & spare containers with utility water',
          detail: 'Keep extra non-potable water for flushing and washing if supply drops.',
        ),
        WeatherChecklistItem(
          id: 'cy-3',
          title: 'Pack grab-and-go evacuation bag',
          detail: 'Include IDs, cash, medications, flashlight, and 3-day food/water.',
        ),
      ],
    ),
  ];
}
