class EmergencyKitItem {
  const EmergencyKitItem({
    required this.id,
    required this.name,
    required this.category,
    this.isCustom = false,
  });

  final String id;
  final String name;
  final String category;
  final bool isCustom;
}

class EmergencyKitService {
  static const List<EmergencyKitItem> defaultItems = [
    // Water & Food (6)
    EmergencyKitItem(id: 'wf-1', name: 'Bottled drinking water (4 L/person/day)', category: 'Water & Food'),
    EmergencyKitItem(id: 'wf-2', name: 'Non-perishable canned food (3-day supply)', category: 'Water & Food'),
    EmergencyKitItem(id: 'wf-3', name: 'Manual can opener', category: 'Water & Food'),
    EmergencyKitItem(id: 'wf-4', name: 'High-energy protein bars & dry snacks', category: 'Water & Food'),
    EmergencyKitItem(id: 'wf-5', name: 'Water purification tablets', category: 'Water & Food'),
    EmergencyKitItem(id: 'wf-6', name: 'Insulated cooler & ice packs', category: 'Water & Food'),

    // Lighting & Power (5)
    EmergencyKitItem(id: 'lp-1', name: 'LED flashlight with spare batteries', category: 'Lighting & Power'),
    EmergencyKitItem(id: 'lp-2', name: 'Rechargeable LED lantern', category: 'Lighting & Power'),
    EmergencyKitItem(id: 'lp-3', name: 'High-capacity USB power bank (20,000 mAh)', category: 'Lighting & Power'),
    EmergencyKitItem(id: 'lp-4', name: 'Solar / hand-crank charger', category: 'Lighting & Power'),
    EmergencyKitItem(id: 'lp-5', name: 'Surge-protected power strip', category: 'Lighting & Power'),

    // Medical & Hygiene (5)
    EmergencyKitItem(id: 'mh-1', name: 'First-aid kit (bandages, antiseptic, gauze)', category: 'Medical & Hygiene'),
    EmergencyKitItem(id: 'mh-2', name: '7-day prescription medication supply', category: 'Medical & Hygiene'),
    EmergencyKitItem(id: 'mh-3', name: 'Hand sanitizer & wet wipes', category: 'Medical & Hygiene'),
    EmergencyKitItem(id: 'mh-4', name: 'N95/KN95 dust masks', category: 'Medical & Hygiene'),
    EmergencyKitItem(id: 'mh-5', name: 'Trash bags & hygiene supplies', category: 'Medical & Hygiene'),

    // Tools & Safety (5)
    EmergencyKitItem(id: 'ts-1', name: 'Multi-tool or utility knife', category: 'Tools & Safety'),
    EmergencyKitItem(id: 'ts-2', name: 'Heavy-duty work gloves', category: 'Tools & Safety'),
    EmergencyKitItem(id: 'ts-3', name: 'Duct tape & waterproof tarp', category: 'Tools & Safety'),
    EmergencyKitItem(id: 'ts-4', name: 'Emergency whistle', category: 'Tools & Safety'),
    EmergencyKitItem(id: 'ts-5', name: 'ABC fire extinguisher', category: 'Tools & Safety'),

    // Documents & Comms (5)
    EmergencyKitItem(id: 'dc-1', name: 'Battery/hand-crank NOAA weather radio', category: 'Documents & Comms'),
    EmergencyKitItem(id: 'dc-2', name: 'Waterproof pouch with IDs & insurance copies', category: 'Documents & Comms'),
    EmergencyKitItem(id: 'dc-3', name: 'Emergency cash in small bills', category: 'Documents & Comms'),
    EmergencyKitItem(id: 'dc-4', name: 'Printed emergency contact list', category: 'Documents & Comms'),
    EmergencyKitItem(id: 'dc-5', name: 'Local area paper map', category: 'Documents & Comms'),
  ];
}
