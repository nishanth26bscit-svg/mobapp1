import 'package:material_ui/material_ui.dart';

import '../services/water_prep_service.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  int _people = 4;
  int _days = 3;
  bool _includeHygiene = true;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final estimate = WaterPrepService.calculateStorage(
      people: _people,
      days: _days,
      includeHygiene: _includeHygiene,
    );

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Water Preparation',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Household storage calculator & purification / storage guides',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),

          // Household storage calculator
          Card(
            elevation: 0,
            color: colors.primaryContainer.withValues(alpha: 0.45),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Household Storage Calculator',
                    style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Household size'),
                      Text(
                        '$_people ${_people == 1 ? 'person' : 'people'}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  Slider(
                    value: _people.toDouble(),
                    min: 1,
                    max: 12,
                    divisions: 11,
                    label: '$_people',
                    onChanged: (v) => setState(() => _people = v.round()),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Preparedness duration'),
                      Text(
                        '$_days ${_days == 1 ? 'day' : 'days'}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  Slider(
                    value: _days.toDouble(),
                    min: 1,
                    max: 14,
                    divisions: 13,
                    label: '$_days d',
                    onChanged: (v) => setState(() => _days = v.round()),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Include hygiene & sanitation (4 L/person/day)'),
                    value: _includeHygiene,
                    onChanged: (v) => setState(() => _includeHygiene = v),
                  ),
                  const Divider(),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Recommended Storage',
                        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '${estimate.totalLiters.toStringAsFixed(0)} L',
                        style: textTheme.headlineSmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Drinking: ${estimate.drinkingLiters.toStringAsFixed(0)} L • Hygiene: ${estimate.hygieneLiters.toStringAsFixed(0)} L',
                    style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),

          // Purification & Storage Guides
          Text(
            'Purification & Storage Guides',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...WaterPrepService.guides.map(
            (guide) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: colors.outlineVariant),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: Icon(
                    guide.category == 'Purification'
                        ? Icons.water_drop_outlined
                        : Icons.inventory_2_outlined,
                  ),
                ),
                title: Text(
                  guide.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('${guide.category} • ${guide.detail}'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
