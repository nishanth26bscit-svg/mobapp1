import 'package:material_ui/material_ui.dart';

import '../services/electrical_safety_service.dart';

class ElectricalSafetyScreen extends StatelessWidget {
  const ElectricalSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Electrical Safety',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Do/Don\'t guides, surge protection, downed lines & generator rules',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),

          _SectionHeader(title: 'Do\'s', icon: Icons.check_circle_outline, color: colors.primary),
          ...ElectricalSafetyService.dos.map((r) => _RuleCard(rule: r, icon: Icons.check, color: colors.primary)),
          const SizedBox(height: 16),

          _SectionHeader(title: 'Don\'ts', icon: Icons.cancel_outlined, color: colors.error),
          ...ElectricalSafetyService.donts.map((r) => _RuleCard(rule: r, icon: Icons.close, color: colors.error)),
          const SizedBox(height: 16),

          _SectionHeader(title: 'Surge Protection', icon: Icons.electrical_services, color: colors.tertiary),
          ...ElectricalSafetyService.surgeProtection.map((r) => _RuleCard(rule: r, icon: Icons.bolt, color: colors.tertiary)),
          const SizedBox(height: 16),

          _SectionHeader(title: 'Downed Power Lines', icon: Icons.warning_amber_outlined, color: colors.error),
          ...ElectricalSafetyService.downedLines.map((r) => _RuleCard(rule: r, icon: Icons.warning_amber, color: colors.error)),
          const SizedBox(height: 16),

          _SectionHeader(title: 'Generator Rules', icon: Icons.power_outlined, color: colors.secondary),
          ...ElectricalSafetyService.generatorRules.map((r) => _RuleCard(rule: r, icon: Icons.power, color: colors.secondary)),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon, required this.color});

  final String title;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Text(
            title,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _RuleCard extends StatelessWidget {
  const _RuleCard({required this.rule, required this.icon, required this.color});

  final ElectricalRule rule;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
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
        title: Text(rule.title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(rule.detail),
      ),
    );
  }
}
