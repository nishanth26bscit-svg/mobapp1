enum RecordCategory {
  preparation('Preparation Decisions'),
  outageLog('Outage Logs'),
  maintenance('Maintenance'),
  lessons('Lessons Learned');

  const RecordCategory(this.label);
  final String label;
}

class JournalRecord {
  const JournalRecord({
    required this.id,
    required this.title,
    required this.detail,
    required this.dateLabel,
    required this.category,
  });

  final String id;
  final String title;
  final String detail;
  final String dateLabel;
  final RecordCategory category;
}

class MyRecordService {
  static const List<JournalRecord> defaultRecords = [
    JournalRecord(
      id: 'rec-1',
      title: 'Purchased 1,000 Wh LiFePO4 Station',
      detail: 'Chose silent indoor battery backup over gas generator for apartment use.',
      dateLabel: '2026-12-15',
      category: RecordCategory.preparation,
    ),
    JournalRecord(
      id: 'rec-2',
      title: 'Grid Outage — 3.5 Hours',
      detail: 'Transformer fault on Elm St. Fridge stayed at 3°C; router ran on UPS.',
      dateLabel: '2026-12-20',
      category: RecordCategory.outageLog,
    ),
    JournalRecord(
      id: 'rec-3',
      title: 'Flushed First-Flush Diverter & Checked Gutters',
      detail: 'Cleared autumn leaves and verified trickle valve drains within 24 hours.',
      dateLabel: '2026-12-26',
      category: RecordCategory.maintenance,
    ),
    JournalRecord(
      id: 'rec-4',
      title: 'Keep Spare USB-C Cables in Bedside Kit',
      detail: 'Had to search in the dark during last outage; added 2 braided cables to kit.',
      dateLabel: '2026-12-28',
      category: RecordCategory.lessons,
    ),
  ];
}
