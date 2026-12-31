import 'package:material_ui/material_ui.dart';

import '../services/elderly_care_service.dart';

class ElderlyCareScreen extends StatelessWidget {
  const ElderlyCareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Elderly Care',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Temperature comfort, fall prevention, medication & buddy check-ins',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),

          _CareSection(
            title: 'Temperature Comfort',
            icon: Icons.thermostat_outlined,
            color: colors.primary,
            items: ElderlyCareService.temperatureComfort,
          ),
          _CareSection(
            title: 'Fall Prevention',
            icon: Icons.accessibility_new_outlined,
            color: colors.tertiary,
            items: ElderlyCareService.fallPrevention,
          ),
          _CareSection(
            title: 'Medication',
            icon: Icons.medication_outlined,
            color: colors.error,
            items: ElderlyCareService.medication,
          ),
          _CareSection(
            title: 'Buddy Check-Ins',
            icon: Icons.people_outline,
            color: colors.secondary,
            items: ElderlyCareService.buddyCheckIns,
          ),
        ],
      ),
    );
  }
}

class _CareSection extends StatelessWidget {
  const _CareSection({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<ElderlyCareTip> items;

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
