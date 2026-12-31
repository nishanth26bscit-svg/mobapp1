class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class SafetyQuizService {
  static const List<QuizQuestion> allQuestions = [
    QuizQuestion(
      question: 'How long does a closed refrigerator keep food safely cold during an outage?',
      options: ['1 hour', '4 hours', '12 hours', '24 hours'],
      correctIndex: 1,
      explanation: 'A closed refrigerator keeps food at safe temperatures (≤4°C / 40°F) for about 4 hours.',
    ),
    QuizQuestion(
      question: 'How far from windows and doors should a fuel generator be placed?',
      options: ['1 meter', '2 meters', 'At least 6 meters (20 ft)', 'Inside the garage'],
      correctIndex: 2,
      explanation: 'Generators must run outdoors at least 6 meters (20 ft) away to prevent fatal carbon monoxide (CO) buildup.',
    ),
    QuizQuestion(
      question: 'What is the minimum safe distance to stay away from a downed power line?',
      options: ['2 meters', '5 meters', '10 meters (35 ft)', '1 meter'],
      correctIndex: 2,
      explanation: 'Always stay at least 10 meters (35 ft) away—assume every downed wire is energized.',
    ),
    QuizQuestion(
      question: 'How much drinking water per person per day is recommended for emergencies?',
      options: ['1 liter', '2 liters', '4 liters', '10 liters'],
      correctIndex: 2,
      explanation: 'Store at least 4 liters (about 1 gallon) of drinking water per person per day.',
    ),
    QuizQuestion(
      question: 'What should you do first for a minor thermal burn?',
      options: ['Apply butter', 'Apply ice', 'Cool under cool running water for 10–20 min', 'Pop blisters'],
      correctIndex: 2,
      explanation: 'Cool running water for 10–20 minutes reduces heat damage; never apply ice or butter.',
    ),
    QuizQuestion(
      question: 'How long does a full, unopened freezer hold safe temperatures?',
      options: ['4 hours', '12 hours', '24 hours', '48 hours'],
      correctIndex: 3,
      explanation: 'A full freezer holds safe temperatures for ~48 hours (24 hours if half-full).',
    ),
    QuizQuestion(
      question: 'Why should you leave one lamp switched ON during an outage?',
      options: ['To drain the grid', 'To know immediately when power returns', 'To warm the room', 'To protect the breaker'],
      correctIndex: 1,
      explanation: 'Leaving one light on alerts you when utility power is restored while keeping other electronics unplugged.',
    ),
    QuizQuestion(
      question: 'What is the safest lighting option around children during a blackout?',
      options: ['Scented candles', 'Kerosene lamps', 'Battery-powered LED lanterns', 'Open fireplace'],
      correctIndex: 2,
      explanation: 'Flameless LED lanterns and glow sticks eliminate burn and fire risks.',
    ),
    QuizQuestion(
      question: 'How long should you boil clear water to purify it at sea level?',
      options: ['10 seconds', '1 full minute', '15 minutes', '30 minutes'],
      correctIndex: 1,
      explanation: 'A rolling boil for 1 full minute (3 minutes above 2,000 m) kills waterborne pathogens.',
    ),
    QuizQuestion(
      question: 'What should you do if you suspect Carbon Monoxide (CO) exposure?',
      options: ['Open a window and stay inside', 'Evacuate to fresh air immediately', 'Take a nap', 'Turn on a fan'],
      correctIndex: 1,
      explanation: 'Evacuate everyone to fresh outdoor air immediately and call emergency services.',
    ),
    QuizQuestion(
      question: 'Why is plugging a generator into a wall outlet dangerous?',
      options: ['It wastes fuel', 'It causes backfeeding that can electrocute lineworkers', 'It dims LEDs', 'It voids phone warranty'],
      correctIndex: 1,
      explanation: 'Backfeeding sends high voltage onto utility lines; always use a licensed transfer switch.',
    ),
    QuizQuestion(
      question: 'Which phone setting saves the most battery when cell signal is very weak?',
      options: ['Max brightness', 'Airplane Mode between check-ins', 'Bluetooth tethering', '4K video'],
      correctIndex: 1,
      explanation: 'Searching for weak cell towers drains battery rapidly; Airplane Mode conserves power.',
    ),
    QuizQuestion(
      question: 'How long should you wait after power restoration before reconnecting heavy appliances?',
      options: ['0 seconds', '5–10 minutes', '2 hours', '24 hours'],
      correctIndex: 1,
      explanation: 'Waiting 5–10 minutes lets grid voltage stabilize and avoids restoration surges.',
    ),
    QuizQuestion(
      question: 'What is a "brownout"?',
      options: ['A planned rolling cut', 'A drop in grid voltage causing lights to dim', 'A 1-second flicker', 'A solar flare'],
      correctIndex: 1,
      explanation: 'A brownout is a reduction in voltage on the power grid.',
    ),
    QuizQuestion(
      question: 'How often should stored tap water in food-grade containers be rotated?',
      options: ['Every 6 months', 'Every 5 years', 'Never', 'Every week'],
      correctIndex: 0,
      explanation: 'Rotate stored tap water every 6 months to keep it fresh and safe.',
    ),
  ];
}
