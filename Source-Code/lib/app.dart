import 'package:material_ui/material_ui.dart';

import 'screens/backup_power_screen.dart';
import 'screens/calculator_screen.dart';
import 'screens/during_outage_screen.dart';
import 'screens/childrens_safety_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/elderly_care_screen.dart';
import 'screens/electrical_safety_screen.dart';
import 'screens/emergency_contacts_screen.dart';
import 'screens/medical_equipment_screen.dart';
import 'screens/mobile_charging_screen.dart';
import 'screens/my_checklist_screen.dart';
import 'screens/night_safety_screen.dart';
import 'screens/weather_prep_screen.dart';
import 'screens/emergency_kit_screen.dart';
import 'screens/faq_screen.dart';
import 'screens/first_aid_screen.dart';
import 'screens/food_safety_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/power_outage_screen.dart';
import 'screens/power_restoration_screen.dart';
import 'screens/safety_quiz_screen.dart';
import 'screens/saved_info_screen.dart';
import 'screens/search_explorer_screen.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onCalculate: () => setState(() => _selectedIndex = 1),
        onNavigate: (index) => setState(() => _selectedIndex = index),
      ),
      const CalculatorScreen(),
      const HistoryScreen(),
      const GuideScreen(),
      const SearchExplorerScreen(),
      const PowerOutageScreen(),
      const EmergencyKitScreen(),
      const FoodSafetyScreen(),
      const FirstAidScreen(),
      const ElectricalSafetyScreen(),
      const ChildrensSafetyScreen(),
      const ElderlyCareScreen(),
      const MedicalEquipmentScreen(),
      const MobileChargingScreen(),
      const BackupPowerScreen(),
      const DuringOutageScreen(),
      const NightSafetyScreen(),
      const WeatherPrepScreen(),
      const EmergencyContactsScreen(),
      const PowerRestorationScreen(),
      const MyChecklistScreen(),
      const SavedInfoScreen(),
      const SafetyQuizScreen(),
      const FaqScreen(),
    ];

    return MaterialApp(
      title: 'RainWater Calculator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.calculate_outlined), selectedIcon: Icon(Icons.calculate), label: 'Calculate'),
            NavigationDestination(icon: Icon(Icons.history_outlined), selectedIcon: Icon(Icons.history), label: 'History'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Guide'),
            NavigationDestination(icon: Icon(Icons.search_outlined), selectedIcon: Icon(Icons.search), label: 'Explore'),
            NavigationDestination(icon: Icon(Icons.bolt_outlined), selectedIcon: Icon(Icons.bolt), label: 'Outages'),
            NavigationDestination(icon: Icon(Icons.medical_services_outlined), selectedIcon: Icon(Icons.medical_services), label: 'Kit'),
            NavigationDestination(icon: Icon(Icons.restaurant_outlined), selectedIcon: Icon(Icons.restaurant), label: 'Food'),
            NavigationDestination(icon: Icon(Icons.healing_outlined), selectedIcon: Icon(Icons.healing), label: 'First Aid'),
            NavigationDestination(icon: Icon(Icons.electrical_services_outlined), selectedIcon: Icon(Icons.electrical_services), label: 'Electrical'),
            NavigationDestination(icon: Icon(Icons.child_care_outlined), selectedIcon: Icon(Icons.child_care), label: 'Kids'),
            NavigationDestination(icon: Icon(Icons.elderly_outlined), selectedIcon: Icon(Icons.elderly), label: 'Elderly'),
            NavigationDestination(icon: Icon(Icons.monitor_heart_outlined), selectedIcon: Icon(Icons.monitor_heart), label: 'Medical'),
            NavigationDestination(icon: Icon(Icons.battery_charging_full_outlined), selectedIcon: Icon(Icons.battery_charging_full), label: 'Charging'),
            NavigationDestination(icon: Icon(Icons.power_outlined), selectedIcon: Icon(Icons.power), label: 'Backup'),
            NavigationDestination(icon: Icon(Icons.flash_off_outlined), selectedIcon: Icon(Icons.flash_off), label: 'Response'),
            NavigationDestination(icon: Icon(Icons.nightlight_outlined), selectedIcon: Icon(Icons.nightlight_round), label: 'Night'),
            NavigationDestination(icon: Icon(Icons.thunderstorm_outlined), selectedIcon: Icon(Icons.thunderstorm), label: 'Weather'),
            NavigationDestination(icon: Icon(Icons.contacts_outlined), selectedIcon: Icon(Icons.contacts), label: 'Contacts'),
            NavigationDestination(icon: Icon(Icons.restart_alt_outlined), selectedIcon: Icon(Icons.restart_alt), label: 'Restore'),
            NavigationDestination(icon: Icon(Icons.checklist_outlined), selectedIcon: Icon(Icons.checklist), label: 'Checklist'),
            NavigationDestination(icon: Icon(Icons.bookmark_outline), selectedIcon: Icon(Icons.bookmark), label: 'Saved'),
            NavigationDestination(icon: Icon(Icons.quiz_outlined), selectedIcon: Icon(Icons.quiz), label: 'Quiz'),
            NavigationDestination(icon: Icon(Icons.help_outline), selectedIcon: Icon(Icons.help), label: 'FAQ'),
          ],
        ),
      ),
    );
  }
}
