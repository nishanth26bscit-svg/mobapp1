import 'package:material_ui/material_ui.dart';

import '../services/night_safety_service.dart';

class NightSafetyScreen extends StatelessWidget {
  const NightSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Night-Time Safety',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Safe lighting, fall prevention & bedtime security',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),

          _NightSection(
            title: 'Safe Lighting',
            icon: Icons.nightlight_round,
            color: colors.primary,
            items: NightSafetyService.safeLighting,
          ),
          _NightSection(
            title: 'Fall Prevention',
            icon: Icons.directions_walk,
            color: colors.tertiary,
            items: NightSafetyService.fallPrevention,
          ),
          _NightSection(
            title: 'Bedtime Security',
            icon: Icons.lock_outline,
            color: colors.secondary,
            items: NightSafetyService.bedtimeSecurity,
          ),
        ],
      ),
    );
  }
}

class _NightSection extends StatelessWidget {
  const _NightSection({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<NightSafetyTip> items;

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
