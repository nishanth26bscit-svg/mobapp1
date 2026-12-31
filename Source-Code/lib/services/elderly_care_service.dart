class ElderlyCareTip {
  const ElderlyCareTip({
    required this.title,
    required this.detail,
  });

  final String title;
  final String detail;
}

class ElderlyCareService {
  static const List<ElderlyCareTip> temperatureComfort = [
    ElderlyCareTip(
      title: 'Layer clothing & blankets',
      detail: 'Use breathable base layers and wool/fleece blankets during cold outages; close unused room doors.',
    ),
    ElderlyCareTip(
      title: 'Prevent overheating',
      detail: 'During heat waves, move to the lowest floor, use battery fans, and apply cool damp cloths.',
    ),
    ElderlyCareTip(
      title: 'Check room thermometer',
      detail: 'Aim to keep living spaces between 18°C and 26°C (65°F–78°F) for older adults.',
    ),
  ];

  static const List<ElderlyCareTip> fallPrevention = [
    ElderlyCareTip(
      title: 'Keep pathways clear',
      detail: 'Remove loose rugs, cords, and clutter between bed, bathroom, and seating areas.',
    ),
    ElderlyCareTip(
      title: 'Motion-activated nightlights',
      detail: 'Place battery-powered LED nightlights along hallways, stairs, and bathroom doorways.',
    ),
    ElderlyCareTip(
      title: 'Keep mobility aids within reach',
      detail: 'Ensure canes, walkers, and non-slip footwear are next to the bed and favorite chair.',
    ),
  ];

  static const List<ElderlyCareTip> medication = [
    ElderlyCareTip(
      title: '7-day backup medication supply',
      detail: 'Keep an updated list of prescriptions, dosages, and pharmacy contacts in the emergency kit.',
    ),
    ElderlyCareTip(
      title: 'Insulated cooler for temperature-sensitive meds',
      detail: 'Store insulin or refrigerated prescriptions in a cooler with ice packs (avoid direct ice contact).',
    ),
    ElderlyCareTip(
      title: 'Backup power for medical devices',
      detail: 'Register life-support equipment (CPAP, oxygen concentrator) with the utility for priority restoration.',
    ),
  ];

  static const List<ElderlyCareTip> buddyCheckIns = [
    ElderlyCareTip(
      title: 'Schedule 2x daily buddy check-ins',
      detail: 'Arrange morning and evening calls or visits with a neighbor, relative, or caregiver.',
    ),
    ElderlyCareTip(
      title: 'Pre-charge phones & medical alert pendants',
      detail: 'Keep a dedicated power bank for the senior\'s phone and test alert pendants monthly.',
    ),
    ElderlyCareTip(
      title: 'Post emergency contacts on the fridge',
      detail: 'Include family numbers, doctor, local emergency services, and utility outage line.',
    ),
  ];
}
