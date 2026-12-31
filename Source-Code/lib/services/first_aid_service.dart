class FirstAidTopic {
  const FirstAidTopic({
    required this.id,
    required this.title,
    required this.urgency,
    required this.steps,
    required this.warning,
  });

  final String id;
  final String title;
  final String urgency;
  final List<String> steps;
  final String warning;
}

class FirstAidService {
  static const List<FirstAidTopic> topics = [
    FirstAidTopic(
      id: 'cuts',
      title: 'Cuts & Bleeding',
      urgency: 'Immediate pressure',
      steps: [
        'Apply firm, direct pressure with a clean cloth or sterile gauze for 5–10 minutes.',
        'Elevate the injured limb above heart level if possible.',
        'Once bleeding slows, rinse gently with clean water and apply an antiseptic + sterile bandage.',
      ],
      warning: 'Call emergency services if bleeding spurts, will not stop after 10 minutes, or the wound is deep.',
    ),
    FirstAidTopic(
      id: 'burns',
      title: 'Burns',
      urgency: 'Cool immediately',
      steps: [
        'Cool the burn under cool (not ice-cold) running water for 10–20 minutes.',
        'Remove rings, watches, or tight clothing near the area before swelling starts.',
        'Cover loosely with a sterile, non-stick dressing or clean plastic wrap.',
      ],
      warning: 'Do not apply ice, butter, or ointments, and do not pop blisters.',
    ),
    FirstAidTopic(
      id: 'falls',
      title: 'Falls & Suspected Fractures',
      urgency: 'Immobilize',
      steps: [
        'Keep the person still; do not move them if neck, back, or hip injury is suspected.',
        'Support the injured limb in the position found using a padded splint or pillow.',
        'Apply a wrapped cold pack to reduce swelling.',
      ],
      warning: 'Seek urgent medical care for head impact, loss of consciousness, or visible deformity.',
    ),
    FirstAidTopic(
      id: 'heat-exhaustion',
      title: 'Heat Exhaustion',
      urgency: 'Cool & hydrate',
      steps: [
        'Move the person to a shaded or air-conditioned area and loosen tight clothing.',
        'Have them sip cool water or an electrolyte drink slowly.',
        'Apply cool, wet cloths to the neck, armpits, and groin, and fan the skin.',
      ],
      warning: 'If confusion, vomiting, or hot dry skin develops (heat stroke), call emergency services immediately.',
    ),
    FirstAidTopic(
      id: 'hypothermia',
      title: 'Hypothermia',
      urgency: 'Warm gradually',
      steps: [
        'Move the person out of cold/wind and replace wet clothing with dry layers.',
        'Warm the center of the body first (chest, neck, head, groin) using blankets.',
        'Offer warm, non-alcoholic, non-caffeinated drinks if they are fully alert.',
      ],
      warning: 'Avoid hot water baths or rubbing limbs; handle gently and seek medical help.',
    ),
    FirstAidTopic(
      id: 'co-exposure',
      title: 'Carbon Monoxide (CO) Exposure',
      urgency: 'Evacuate now',
      steps: [
        'Immediately move everyone into fresh outdoor air and leave doors/windows open.',
        'Turn off generators, stoves, or fuel-burning heaters if safe to do so.',
        'Call emergency services and monitor for headache, dizziness, nausea, or confusion.',
      ],
      warning: 'Do not re-enter the building until emergency responders declare it safe.',
    ),
  ];
}
