import 'package:material_ui/material_ui.dart';

import '../services/backup_power_service.dart';

class BackupPowerScreen extends StatefulWidget {
  const BackupPowerScreen({super.key});

  @override
  State<BackupPowerScreen> createState() => _BackupPowerScreenState();
}

class _BackupPowerScreenState extends State<BackupPowerScreen> {
  double _capacityWh = 1000;
  double _loadWatts = 120;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final runtimeHours = BackupPowerService.estimateRuntimeHours(
      capacityWh: _capacityWh,
      loadWatts: _loadWatts,
    );

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Backup Power',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Generators vs. Inverters vs. Power Banks & Wh/Watt runtime estimator',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),

          // Wh / Watt Runtime Estimator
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
                    'Wh / Watt Runtime Estimator',
                    style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Battery Capacity'),
                      Text(
                        '${_capacityWh.toStringAsFixed(0)} Wh',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  Slider(
                    value: _capacityWh,
                    min: 100,
                    max: 3000,
                    divisions: 29,
                    label: '${_capacityWh.toStringAsFixed(0)} Wh',
                    onChanged: (v) => setState(() => _capacityWh = v),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Device Load'),
                      Text(
                        '${_loadWatts.toStringAsFixed(0)} W',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  Slider(
                    value: _loadWatts,
                    min: 10,
                    max: 1000,
                    divisions: 99,
                    label: '${_loadWatts.toStringAsFixed(0)} W',
                    onChanged: (v) => setState(() => _loadWatts = v),
                  ),
                  const Divider(),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Estimated Runtime (85% eff.)',
                        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '${runtimeHours.toStringAsFixed(1)} hrs',
                        style: textTheme.headlineSmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),

          // Generators vs. Inverters vs. Power Banks
          Text(
            'Generators vs. Inverters vs. Power Banks',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...BackupPowerService.comparison.map(
            (option) => Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: colors.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      option.type,
                      style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Best for: ${option.bestFor}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('Pros: ${option.pros}', style: textTheme.bodyMedium),
                    const SizedBox(height: 4),
                    Text('Cons: ${option.cons}', style: textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
