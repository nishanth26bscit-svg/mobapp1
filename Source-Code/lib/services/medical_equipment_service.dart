class BackupPowerStrategy {
  const BackupPowerStrategy({
    required this.title,
    required this.detail,
  });

  final String title;
  final String detail;
}

class MedicalDeviceLog {
  const MedicalDeviceLog({
    required this.id,
    required this.deviceName,
    required this.backupSource,
    required this.runtimeHours,
    required this.isReady,
  });

  final String id;
  final String deviceName;
  final String backupSource;
  final int runtimeHours;
  final bool isReady;

  MedicalDeviceLog copyWith({bool? isReady}) {
    return MedicalDeviceLog(
      id: id,
      deviceName: deviceName,
      backupSource: backupSource,
      runtimeHours: runtimeHours,
      isReady: isReady ?? this.isReady,
    );
  }
}

class MedicalEquipmentService {
  static const List<BackupPowerStrategy> strategies = [
    BackupPowerStrategy(
      title: 'Portable LiFePO4 Power Station',
      detail: 'Size a pure-sine-wave battery station (500–1,500 Wh) for CPAP, nebulizers, and oxygen concentrators.',
    ),
    BackupPowerStrategy(
      title: 'Uninterruptible Power Supply (UPS)',
      detail: 'Keep critical bedside devices plugged into a UPS for instant, zero-gap switchover during blackouts.',
    ),
    BackupPowerStrategy(
      title: 'Utility Medical Priority Registration',
      detail: 'Enroll life-sustaining equipment with your electric utility for advance outage alerts and priority restoration.',
    ),
    BackupPowerStrategy(
      title: '12V DC Adapter & Solar Recharge',
      detail: 'Use a 12V DC car cord (more efficient than AC inverters) and portable solar panels for multi-day outages.',
    ),
  ];

  static const List<MedicalDeviceLog> defaultDevices = [
    MedicalDeviceLog(
      id: 'dev-cpap',
      deviceName: 'CPAP Machine',
      backupSource: '750 Wh Power Station',
      runtimeHours: 14,
      isReady: true,
    ),
    MedicalDeviceLog(
      id: 'dev-nebulizer',
      deviceName: 'Portable Nebulizer',
      backupSource: 'Internal Li-ion + USB-C Bank',
      runtimeHours: 8,
      isReady: true,
    ),
    MedicalDeviceLog(
      id: 'dev-oxygen',
      deviceName: 'Oxygen Concentrator',
      backupSource: '1,500 Wh Station + Spare Cylinders',
      runtimeHours: 10,
      isReady: false,
    ),
  ];
}
