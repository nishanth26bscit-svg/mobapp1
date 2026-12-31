import 'package:material_ui/material_ui.dart';

import '../services/preparation_guide_service.dart';

class GuideScreen extends StatefulWidget {
  const GuideScreen({super.key});

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  final Set<String> _completedIds = {};

  int get _totalItems => PreparationGuideService.phases
      .fold<int>(0, (sum, phase) => sum + phase.items.length);

  void _toggleItem(String id) {
    setState(() {
      if (_completedIds.contains(id)) {
        _completedIds.remove(id);
      } else {
        _completedIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final total = _totalItems;
    final completed = _completedIds.length;
    final progress = total == 0 ? 0.0 : completed / total;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Preparation Guide',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Phased timeline with checkable readiness tasks',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 16),

          // Overall progress card
          Card(
            elevation: 0,
            color: colors.primaryContainer.withValues(alpha: 0.45),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Overall Readiness',
                        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '$completed / $total completed',
                        style: textTheme.titleSmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(value: progress, minHeight: 8),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Phased timeline
          ...PreparationGuideService.phases.map((phase) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.timeline, size: 18, color: colors.primary),
                      const SizedBox(width: 8),
                      Text(
                        phase.phaseLabel,
                        style: textTheme.labelLarge?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    phase.title,
                    style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  ...phase.items.map((item) {
                    final checked = _completedIds.contains(item.id);
                    return Card(
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: checked ? colors.primary : colors.outlineVariant,
                        ),
                      ),
                      child: CheckboxListTile(
                        value: checked,
                        onChanged: (_) => _toggleItem(item.id),
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(
                          item.title,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            decoration:
                                checked ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Text(item.detail),
                      ),
                    );
                  }),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
