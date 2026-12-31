class FaqItem {
  const FaqItem({
    required this.id,
    required this.category,
    required this.question,
    required this.answer,
  });

  final String id;
  final String category;
  final String question;
  final String answer;
}

class FaqService {
  static const List<String> categories = [
    'All',
    'Power & Grid',
    'Food & Water',
    'Safety & Medical',
    'Backup Gear',
  ];

  static const List<FaqItem> items = [
    FaqItem(
      id: 'faq-1',
      category: 'Power & Grid',
      question: '1. What is the difference between a blackout and a brownout?',
      answer: 'A blackout is a total loss of power; a brownout is a voltage drop that dims lights and can strain motors.',
    ),
    FaqItem(
      id: 'faq-2',
      category: 'Power & Grid',
      question: '2. Why should I leave one light switched ON during an outage?',
      answer: 'It immediately alerts you when utility power returns while you keep sensitive electronics unplugged.',
    ),
    FaqItem(
      id: 'faq-3',
      category: 'Power & Grid',
      question: '3. How long should I wait before plugging appliances back in?',
      answer: 'Wait 5–10 minutes after power stabilizes so restoration voltage surges do not damage electronics.',
    ),
    FaqItem(
      id: 'faq-4',
      category: 'Power & Grid',
      question: '4. What is a rolling blackout?',
      answer: 'A planned, rotating power cut used by utilities when electricity demand exceeds available supply.',
    ),
    FaqItem(
      id: 'faq-5',
      category: 'Food & Water',
      question: '5. How long does a closed refrigerator keep food safe?',
      answer: 'Up to 4 hours if the door remains closed. Discard perishables held above 4°C (40°F) for 2+ hours.',
    ),
    FaqItem(
      id: 'faq-6',
      category: 'Food & Water',
      question: '6. How long does a freezer hold safe temperatures?',
      answer: 'About 48 hours for a full, unopened freezer and 24 hours for a half-full freezer.',
    ),
    FaqItem(
      id: 'faq-7',
      category: 'Food & Water',
      question: '7. How much emergency drinking water should I store?',
      answer: 'Store at least 4 liters per person per day for drinking and cooking, plus 4 L/day for hygiene if possible.',
    ),
    FaqItem(
      id: 'faq-8',
      category: 'Food & Water',
      question: '8. How often should stored tap water be rotated?',
      answer: 'Rotate stored tap water in sanitized food-grade containers every 6 months.',
    ),
    FaqItem(
      id: 'faq-9',
      category: 'Safety & Medical',
      question: '9. How far from my home must a fuel generator run?',
      answer: 'Always outdoors at least 6 meters (20 ft) away from windows, doors, and vents to prevent CO poisoning.',
    ),
    FaqItem(
      id: 'faq-10',
      category: 'Safety & Medical',
      question: '10. How far should I stay from a downed power line?',
      answer: 'Stay at least 10 meters (35 ft) away and assume every downed wire is energized and lethal.',
    ),
    FaqItem(
      id: 'faq-11',
      category: 'Safety & Medical',
      question: '11. Are candles safe for outage lighting around children?',
      answer: 'No. Use flameless battery LED lanterns or glow sticks to avoid burns and tip-over fires.',
    ),
    FaqItem(
      id: 'faq-12',
      category: 'Safety & Medical',
      question: '12. How should refrigerated medications like insulin be stored?',
      answer: 'Keep them in an insulated cooler with ice packs, avoiding direct contact with ice.',
    ),
    FaqItem(
      id: 'faq-13',
      category: 'Backup Gear',
      question: '13. Why is backfeeding a generator into a wall outlet dangerous?',
      answer: 'It sends high voltage onto utility lines, endangering lineworkers. Always use a transfer switch.',
    ),
    FaqItem(
      id: 'faq-14',
      category: 'Backup Gear',
      question: '14. How many phone charges does a 20,000 mAh power bank provide?',
      answer: 'Typically 4–5 full smartphone charges depending on phone battery size and cable efficiency.',
    ),
    FaqItem(
      id: 'faq-15',
      category: 'Backup Gear',
      question: '15. How do I estimate runtime for a battery power station?',
      answer: 'Multiply battery Wh by 0.85 (efficiency) and divide by the device load in Watts.',
    ),
    FaqItem(
      id: 'faq-16',
      category: 'Backup Gear',
      question: '16. What phone setting saves the most battery in weak signal areas?',
      answer: 'Enable Low Power Mode and use Airplane Mode between check-ins so the phone stops hunting for towers.',
    ),
  ];

  static List<FaqItem> filter({
    required String query,
    required String category,
  }) {
    final q = query.trim().toLowerCase();
    return items.where((item) {
      if (category != 'All' && item.category != category) return false;
      if (q.isEmpty) return true;
      return item.question.toLowerCase().contains(q) ||
          item.answer.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q);
    }).toList();
  }
}
