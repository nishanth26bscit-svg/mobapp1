class ChildSafetyCardItem {
  const ChildSafetyCardItem({
    required this.title,
    required this.detail,
  });

  final String title;
  final String detail;
}

class ChildrensSafetyService {
  static const List<ChildSafetyCardItem> calmingTips = [
    ChildSafetyCardItem(
      title: 'Explain simply & calmly',
      detail: 'Use reassuring, age-appropriate words: "The lights are resting, and we have flashlights ready."',
    ),
    ChildSafetyCardItem(
      title: '4-4-4 Box Breathing',
      detail: 'Breathe in for 4 seconds, hold for 4 seconds, breathe out for 4 seconds together.',
    ),
    ChildSafetyCardItem(
      title: 'Keep a familiar routine',
      detail: 'Stick to regular snack, story, and bedtime cues so children feel secure.',
    ),
  ];

  static const List<ChildSafetyCardItem> flamelessLighting = [
    ChildSafetyCardItem(
      title: 'LED lanterns & puck lights',
      detail: 'Place cool-to-the-touch battery LED lanterns in hallways and kids\' rooms.',
    ),
    ChildSafetyCardItem(
      title: 'Glow sticks for nightlights',
      detail: 'Use chemical glow sticks as safe, zero-heat nightlights inside tents or bedrooms.',
    ),
    ChildSafetyCardItem(
      title: 'Keep candles out of reach',
      detail: 'Avoid open-flame candles around children and pets to prevent burns and tip-over fires.',
    ),
  ];

  static const List<ChildSafetyCardItem> screenFreeActivities = [
    ChildSafetyCardItem(
      title: 'Shadow puppet theater',
      detail: 'Use a flashlight against a blank wall to tell stories and make animal shapes.',
    ),
    ChildSafetyCardItem(
      title: 'Indoor blanket fort',
      detail: 'Build a cozy reading or board-game fort with pillows, blankets, and LED string lights.',
    ),
    ChildSafetyCardItem(
      title: 'Card games, puzzles & coloring',
      detail: 'Keep a dedicated outage bin with playing cards, coloring books, and crayons.',
    ),
  ];

  static const List<ChildSafetyCardItem> infoCards = [
    ChildSafetyCardItem(
      title: 'Family ID & Emergency Card',
      detail: 'Keep a printed card with child\'s full name, allergies, parent phone numbers, and meeting point.',
    ),
    ChildSafetyCardItem(
      title: 'Comfort Kit Checklist',
      detail: 'Pack a favorite stuffed toy, spare clothes, snacks, and a small flashlight for each child.',
    ),
  ];
}
