import 'package:material_ui/material_ui.dart';

import '../services/power_restoration_service.dart';

class PowerRestorationScreen extends StatefulWidget {
  const PowerRestorationScreen({super.key});

  @override
  State<PowerRestorationScreen> createState() => _PowerRestorationScreenState();
}

class _PowerRestorationScreenState extends State<PowerRestorationScreen> {
  final Set<String> _completedIds = {};

  void _toggle(String id) {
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

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Power Restoration',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Safe appliance reconnection & restocking steps',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),

          Text(
            'Safe Appliance Reconnection',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ...PowerRestorationService.applianceReconnection.map(
            (step) => _StepCard(
              step: step,
              checked: _completedIds.contains(step.id),
              onChanged: () => _toggle(step.id),
            ),
          ),
          const SizedBox(height: 18),

          Text(
            'Restocking Steps',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ...PowerRestorationService.restockingSteps.map(
            (step) => _StepCard(
              step: step,
              checked: _completedIds.contains(step.id),
              onChanged: () => _toggle(step.id),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.step,
    required this.checked,
    required this.onChanged,
  });

  final RestorationStep step;
  final bool checked;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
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
        onChanged: (_) => onChanged(),
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(
          step.title,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            decoration: checked ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(step.detail),
      ),
    );
  }
}
