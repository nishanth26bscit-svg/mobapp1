class EmergencyContact {
  const EmergencyContact({
    required this.id,
    required this.name,
    required this.phone,
    required this.category,
    this.isPinned = false,
  });

  final String id;
  final String name;
  final String phone;
  final String category;
  final bool isPinned;

  EmergencyContact copyWith({
    String? name,
    String? phone,
    String? category,
    bool? isPinned,
  }) {
    return EmergencyContact(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      category: category ?? this.category,
      isPinned: isPinned ?? this.isPinned,
    );
  }
}

class EmergencyContactsService {
  static const List<EmergencyContact> defaultContacts = [
    EmergencyContact(
      id: 'ec-1',
      name: 'National Emergency Services',
      phone: '112',
      category: 'Emergency',
      isPinned: true,
    ),
    EmergencyContact(
      id: 'ec-2',
      name: 'Local Electric Utility Outage Line',
      phone: '1912',
      category: 'Utility',
      isPinned: true,
    ),
    EmergencyContact(
      id: 'ec-3',
      name: 'Fire & Rescue',
      phone: '101',
      category: 'Emergency',
    ),
    EmergencyContact(
      id: 'ec-4',
      name: 'Ambulance / Medical',
      phone: '108',
      category: 'Medical',
    ),
    EmergencyContact(
      id: 'ec-5',
      name: 'Poison Control / Water Utility',
      phone: '1916',
      category: 'Utility',
    ),
  ];

  static List<EmergencyContact> sorted(List<EmergencyContact> contacts) {
    final copy = List<EmergencyContact>.of(contacts);
    copy.sort((a, b) {
      if (a.isPinned != b.isPinned) {
        return a.isPinned ? -1 : 1;
      }
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return copy;
  }
}
