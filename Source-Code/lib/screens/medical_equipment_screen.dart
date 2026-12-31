import 'package:material_ui/material_ui.dart';

import '../services/medical_equipment_service.dart';

class MedicalEquipmentScreen extends StatefulWidget {
  const MedicalEquipmentScreen({super.key});

  @override
  State<MedicalEquipmentScreen> createState() => _MedicalEquipmentScreenState();
}

class _MedicalEquipmentScreenState extends State<MedicalEquipmentScreen> {
  final List<MedicalDeviceLog> _devices = List.of(MedicalEquipmentService.defaultDevices);

  void _toggleReady(int index) {
    setState(() {
      final current = _devices[index];
      _devices[index] = current.copyWith(isReady: !current.isReady);
    });
  }

  Future<void> _showAddDeviceDialog() async {
    final nameController = TextEditingController();
    final backupController = TextEditingController();
    final hoursController = TextEditingController(text: '8');

    final added = await showDialog<MedicalDeviceLog>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Medical Device'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Device name',
                hintText: 'e.g. Glucose Monitor',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: backupController,
              decoration: const InputDecoration(
                labelText: 'Backup power source',
                hintText: 'e.g. 500 Wh Power Station',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Estimated runtime (hours)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = nameController.text.trim();
              final backup = backupController.text.trim();
              if (name.isEmpty) return;
              final hours = int.tryParse(hoursController.text.trim()) ?? 8;
              Navigator.pop(
                context,
                MedicalDeviceLog(
                  id: 'dev-${DateTime.now().millisecondsSinceEpoch}',
                  deviceName: name,
                  backupSource: backup.isEmpty ? 'Battery Backup' : backup,
                  runtimeHours: hours,
                  isReady: true,
                ),
              );
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (added != null) {
      setState(() => _devices.add(added));
    }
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
            'Medical Equipment',
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Backup power strategies & personal device readiness log',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 18),

          // Personal Device Readiness Log
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Personal Device Readiness Log',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              TextButton.icon(
                onPressed: _showAddDeviceDialog,
                icon: const Icon(Icons.add),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ..._devices.asMap().entries.map((entry) {
            final idx = entry.key;
            final device = entry.value;
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: device.isReady ? colors.primary : colors.error,
                ),
              ),
              child: CheckboxListTile(
                value: device.isReady,
                onChanged: (_) => _toggleReady(idx),
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(
                  device.deviceName,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  '${device.backupSource} • ~${device.runtimeHours}h runtime',
                ),
                secondary: Text(
                  device.isReady ? 'READY' : 'CHECK',
                  style: textTheme.labelSmall?.copyWith(
                    color: device.isReady ? colors.primary : colors.error,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 20),

          // Backup Power Strategies
          Text(
            'Backup Power Strategies',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...MedicalEquipmentService.strategies.map(
            (strategy) => Card(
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
                  child: const Icon(Icons.battery_charging_full),
                ),
                title: Text(
                  strategy.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(strategy.detail),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
