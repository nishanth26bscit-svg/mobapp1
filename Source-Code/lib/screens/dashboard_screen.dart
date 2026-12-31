import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.onCalculate,
    this.onNavigate,
  });

  final VoidCallback onCalculate;
  final ValueChanged<int>? onNavigate;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  static const List<String> _quickSearchTags = [
    'Calculator',
    'History',
    'Guide',
    'Tank Sizing',
    'Filtration',
  ];

  static const List<_ModuleItem> _modules = [
    _ModuleItem(
      title: 'Rainwater Calculator',
      subtitle: 'Estimate harvestable volume from roof area & rainfall',
      icon: Icons.calculate_outlined,
      tabIndex: 1,
      keywords: ['calculator', 'tank sizing', 'estimate'],
    ),
    _ModuleItem(
      title: 'Collection History',
      subtitle: 'Review past calculations and saved site profiles',
      icon: Icons.history_outlined,
      tabIndex: 2,
      keywords: ['history', 'saved', 'logs'],
    ),
    _ModuleItem(
      title: 'Harvesting Guide',
      subtitle: 'Best practices for gutters, first-flush & filtration',
      icon: Icons.menu_book_outlined,
      tabIndex: 3,
      keywords: ['guide', 'filtration', 'maintenance'],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyTag(String tag) {
    final next = _searchQuery.toLowerCase() == tag.toLowerCase() ? '' : tag;
    _searchController.text = next;
    setState(() => _searchQuery = next);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final query = _searchQuery.trim().toLowerCase();

    final filteredModules = query.isEmpty
        ? _modules
        : _modules.where((module) {
            return module.title.toLowerCase().contains(query) ||
                module.subtitle.toLowerCase().contains(query) ||
                module.keywords.any((k) => k.contains(query));
          }).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'RainWater',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Collection planner',
            style: textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),

          // Hero section with Hero Search Bar
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [colors.primary, colors.tertiary]),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'READY TO PLAN?',
                  style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Estimate your rainwater potential',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search modules, tank sizing, guides...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: colors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: widget.onCalculate,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: colors.primary,
                  ),
                  icon: const Icon(Icons.calculate),
                  label: const Text('Start calculation'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Quick-search tags
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _quickSearchTags.map((tag) {
              final selected = _searchQuery.toLowerCase() == tag.toLowerCase();
              return FilterChip(
                label: Text(tag),
                selected: selected,
                onSelected: (_) => _applyTag(tag),
              );
            }).toList(),
          ),
          const SizedBox(height: 22),

          // Readiness snapshot with Readiness Ring
          Text(
            'PowerPlan Readiness',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 0,
            color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 64,
                        height: 64,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: 0.78,
                              strokeWidth: 7,
                              backgroundColor: colors.outlineVariant,
                            ),
                            Center(
                              child: Text(
                                '78%',
                                style: textTheme.titleSmall?.copyWith(
                                  color: colors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Overall Preparedness',
                              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Kit, checklists, saved notes & records on track',
                              style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Row(
                    children: [
                      Expanded(
                        child: _SnapshotMetric(label: 'Kit / Checklist', value: '26 items'),
                      ),
                      Expanded(
                        child: _SnapshotMetric(label: 'Saved Notes', value: '2 pinned'),
                      ),
                      Expanded(
                        child: _SnapshotMetric(label: 'Records', value: '4 logged'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),

          // Module directory
          Text(
            'Module directory',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          if (filteredModules.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text(
                  'No modules match "$_searchQuery"',
                  style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                ),
              ),
            )
          else
            ...filteredModules.map(
              (module) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: colors.outlineVariant),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colors.primaryContainer,
                      foregroundColor: colors.onPrimaryContainer,
                      child: Icon(module.icon),
                    ),
                    title: Text(
                      module.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(module.subtitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      if (widget.onNavigate != null) {
                        widget.onNavigate!(module.tabIndex);
                      } else if (module.tabIndex == 1) {
                        widget.onCalculate();
                      }
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SnapshotMetric extends StatelessWidget {
  const _SnapshotMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant)),
        const SizedBox(height: 2),
        Text(value, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _ModuleItem {
  const _ModuleItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tabIndex,
    required this.keywords,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final int tabIndex;
  final List<String> keywords;
}
