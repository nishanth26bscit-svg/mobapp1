import 'package:material_ui/material_ui.dart';

import '../services/weather_prep_service.dart';

class WeatherPrepScreen extends StatefulWidget {
  const WeatherPrepScreen({super.key});

  @override
  State<WeatherPrepScreen> createState() => _WeatherPrepScreenState();
}

class _WeatherPrepScreenState extends State<WeatherPrepScreen> {
  String _selectedScenarioId = WeatherPrepService.scenarios.first.id;
  final Set<String> _checkedIds = {};

  void _toggle(String id) {
    setState(() {
      if (_checkedIds.contains(id)) {
        _checkedIds.remove(id);
      } else {
        _checkedIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final scenario = WeatherPrepService.scenarios
        .firstWhere((s) => s.id == _selectedScenarioId);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Weather Preparation',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Tailored checklists for storms, heatwaves, cold snaps & cyclones',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: WeatherPrepService.scenarios.map((s) {
              return ChoiceChip(
                label: Text(s.name),
                selected: s.id == _selectedScenarioId,
                onSelected: (_) => setState(() => _selectedScenarioId = s.id),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          ...scenario.items.map((item) {
            final checked = _checkedIds.contains(item.id);
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: checked ? colors.primary : colors.outlineVariant,
                ),
              ),
              child: CheckboxListTile(
                value: checked,
                onChanged: (_) => _toggle(item.id),
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    decoration: checked ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(item.detail),
              ),
            );
          }),
        ],
      ),
    );
  }
}
