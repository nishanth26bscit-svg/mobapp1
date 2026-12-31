enum TopicCategory {
  guides('Guides'),
  kits('Kits'),
  tasks('Tasks'),
  contacts('Contacts'),
  notes('Notes'),
  records('Records'),
  faqs('FAQs');

  const TopicCategory(this.label);
  final String label;
}

class SearchTopic {
  const SearchTopic({
    required this.id,
    required this.title,
    required this.summary,
    required this.body,
    required this.category,
    required this.tags,
  });

  final String id;
  final String title;
  final String summary;
  final String body;
  final TopicCategory category;
  final List<String> tags;

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    final terms = q.split(RegExp(r'\s+'));
    final searchable =
        '${title.toLowerCase()} ${summary.toLowerCase()} ${body.toLowerCase()} ${category.label.toLowerCase()} ${tags.join(' ').toLowerCase()}';
    return terms.every((term) => searchable.contains(term));
  }
}

class TopicSearchService {
  static const List<SearchTopic> allTopics = [
    // Guides
    SearchTopic(
      id: 'guide-first-flush',
      title: 'First-Flush Diverter Setup',
      summary: 'Divert initial roof runoff before it enters your storage tank.',
      body: 'Install a vertical first-flush chamber sized to 0.5-1.0 L per m2 of roof area to keep dust, leaves, and bird droppings out of your main cistern.',
      category: TopicCategory.guides,
      tags: ['filtration', 'gutter', 'water quality'],
    ),
    SearchTopic(
      id: 'guide-tank-sizing',
      title: 'Tank Sizing & Demand Calculation',
      summary: 'Match cistern capacity to dry-spell days and roof yield.',
      body: 'Multiply roof catchment area (m2) by annual rainfall (mm) and runoff coefficient (0.8-0.9) to estimate annual harvestable liters.',
      category: TopicCategory.guides,
      tags: ['tank sizing', 'calculator', 'storage'],
    ),
    // Kits
    SearchTopic(
      id: 'kit-mesh-screen',
      title: 'Leaf & Debris Mesh Screen Kit',
      summary: 'Stainless 400-micron angled screen for downspout inlets.',
      body: 'Self-cleaning angled stainless steel mesh prevents mosquitoes and coarse organic matter from entering pipes.',
      category: TopicCategory.kits,
      tags: ['mesh', 'downspout', 'mosquito'],
    ),
    SearchTopic(
      id: 'kit-uv-filter',
      title: 'Dual-Stage Sediment + UV Kit',
      summary: '5-micron sediment cartridge paired with UV-C disinfection.',
      body: 'Recommended for potable or indoor non-potable reuse where microbial reduction is required.',
      category: TopicCategory.kits,
      tags: ['uv', 'filtration', 'potable'],
    ),
    // Tasks
    SearchTopic(
      id: 'task-gutter-clean',
      title: 'Quarterly Gutter Inspection',
      summary: 'Clear leaves and check downspout slope before monsoon.',
      body: 'Inspect fascia brackets, clear valley flashing, and flush downspouts with a garden hose.',
      category: TopicCategory.tasks,
      tags: ['maintenance', 'gutter', 'schedule'],
    ),
    SearchTopic(
      id: 'task-flush-valve',
      title: 'Drain First-Flush Slow-Release Valve',
      summary: 'Verify trickle weep-hole is unclogged after heavy storms.',
      body: 'Unscrew bottom cap, rinse accumulated silt, and confirm slow-drain orifice resets within 24 hours.',
      category: TopicCategory.tasks,
      tags: ['first-flush', 'valve', 'inspection'],
    ),
    // Contacts
    SearchTopic(
      id: 'contact-plumber',
      title: 'Local Rainwater Plumber',
      summary: 'Certified backflow & cistern tie-in specialist.',
      body: 'Call for municipal potable-backup cross-connection valves, booster pumps, and overflow trenching.',
      category: TopicCategory.contacts,
      tags: ['plumber', 'backflow', 'pump'],
    ),
    SearchTopic(
      id: 'contact-lab',
      title: 'Water Quality Testing Lab',
      summary: 'Annual coliform, pH, and turbidity testing.',
      body: 'Submit 250 mL sterile sample bottle within 6 hours of collection for bacterial and mineral analysis.',
      category: TopicCategory.contacts,
      tags: ['testing', 'lab', 'water quality'],
    ),
    // Notes
    SearchTopic(
      id: 'note-roof-coeff',
      title: 'Metal Roof Runoff Coefficient',
      summary: 'Corrugated metal yields ~0.90 vs 0.75 for concrete tile.',
      body: 'Smooth painted metal roofs shed water faster with lower absorption loss during light showers.',
      category: TopicCategory.notes,
      tags: ['roof', 'coefficient', 'yield'],
    ),
    SearchTopic(
      id: 'note-overflow',
      title: 'Overflow Routing Reminder',
      summary: 'Direct tank overflow at least 3 m away from foundation.',
      body: 'Use a screened overflow pipe feeding a vegetated bioswale or recharge pit.',
      category: TopicCategory.notes,
      tags: ['overflow', 'drainage', 'recharge'],
    ),
    // Records
    SearchTopic(
      id: 'record-2026-q1',
      title: 'Site A - 5,000 L Tank Estimate',
      summary: '120 m2 metal roof at 850 mm annual rainfall.',
      body: 'Estimated annual yield: 91,800 L. Recommended tank: 5,000 L with 60 L first-flush diverter.',
      category: TopicCategory.records,
      tags: ['history', 'estimate', 'site a'],
    ),
    SearchTopic(
      id: 'record-filter-change',
      title: 'Filter Cartridge Log - Oct 2026',
      summary: 'Replaced 5-micron sediment cartridge after 6 months.',
      body: 'Pressure drop returned from 14 psi to 3 psi; next replacement scheduled for April.',
      category: TopicCategory.records,
      tags: ['log', 'filter', 'maintenance'],
    ),
    // FAQs
    SearchTopic(
      id: 'faq-mosquito',
      title: 'How do I prevent mosquitoes in my tank?',
      summary: 'Seal all inlets, overflows, and vents with 1 mm mesh.',
      body: 'Ensure no standing water remains in gutters and keep the tank access hatch tightly gasketed.',
      category: TopicCategory.faqs,
      tags: ['mosquito', 'mesh', 'safety'],
    ),
    SearchTopic(
      id: 'faq-drinking',
      title: 'Can harvested rainwater be used for drinking?',
      summary: 'Only with proper filtration, disinfection, and testing.',
      body: 'Use first-flush diversion, 5-micron + carbon filtration, UV-C or chlorination, and regular lab testing.',
      category: TopicCategory.faqs,
      tags: ['potable', 'drinking', 'uv'],
    ),
  ];

  static List<SearchTopic> search({
    required String query,
    TopicCategory? category,
  }) {
    return allTopics.where((topic) {
      if (category != null && topic.category != category) return false;
      return topic.matches(query);
    }).toList();
  }
}
