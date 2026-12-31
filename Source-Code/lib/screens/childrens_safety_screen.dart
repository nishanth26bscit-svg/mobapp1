import 'package:material_ui/material_ui.dart';

import '../services/childrens_safety_service.dart';

class ChildrensSafetyScreen extends StatelessWidget {
  const ChildrensSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Children\'s Safety',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Calming tips, flameless lighting, screen-free activities & info cards',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),

          _Section(
            title: 'Calming Tips',
            icon: Icons.favorite_outline,
            color: colors.primary,
            items: ChildrensSafetyService.calmingTips,
          ),
          _Section(
            title: 'Flameless Lighting',
            icon: Icons.lightbulb_outline,
            color: colors.tertiary,
            items: ChildrensSafetyService.flamelessLighting,
          ),
          _Section(
            title: 'Screen-Free Activities',
            icon: Icons.toys_outlined,
            color: colors.secondary,
            items: ChildrensSafetyService.screenFreeActivities,
          ),
          _Section(
            title: 'Info Cards',
            icon: Icons.badge_outlined,
            color: colors.primary,
            items: ChildrensSafetyService.infoCards,
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<ChildSafetyCardItem> items;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...items.map(
            (item) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: colors.outlineVariant),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: color.withValues(alpha: 0.14),
                  foregroundColor: color,
                  child: Icon(icon, size: 18),
                ),
                title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(item.detail),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
