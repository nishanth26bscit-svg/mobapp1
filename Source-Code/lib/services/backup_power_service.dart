class BackupPowerOption {
  const BackupPowerOption({
    required this.type,
    required this.bestFor,
    required this.pros,
    required this.cons,
  });

  final String type;
  final String bestFor;
  final String pros;
  final String cons;
}

class BackupPowerService {
  static const List<BackupPowerOption> comparison = [
    BackupPowerOption(
      type: 'Generators (Gas / Dual-Fuel)',
      bestFor: 'Multi-day whole-home or heavy-appliance outages',
      pros: 'High output (2,000–10,000W+), runs indefinitely with fuel.',
      cons: 'Must run outdoors ≥6 m away (CO hazard), noisy, needs fuel & maintenance.',
    ),
    BackupPowerOption(
      type: 'Inverters (12V Battery + Inverter)',
      bestFor: 'Medium loads (routers, lights, laptops, small fans)',
      pros: 'Silent, zero emissions indoors, pure sine wave safe for electronics.',
      cons: 'Limited by battery bank Wh; requires recharging via grid, car, or solar.',
    ),
    BackupPowerOption(
      type: 'Power Banks / LiFePO4 Stations',
      bestFor: 'Phones, tablets, CPAP, LED lanterns, medical devices',
      pros: 'Plug-and-play, safe indoors, portable, fast USB-C PD & AC outlets.',
      cons: 'Higher cost per Wh than fuel; not suited for central AC or electric stoves.',
    ),
  ];

  /// Estimates runtime in hours: (capacityWh * efficiency) / loadWatts
  static double estimateRuntimeHours({
    required double capacityWh,
    required double loadWatts,
    double efficiency = 0.85,
  }) {
    if (loadWatts <= 0) return 0;
    return (capacityWh * efficiency) / loadWatts;
  }
}
