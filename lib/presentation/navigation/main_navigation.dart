import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../screens/intake_screen.dart';
import '../screens/manuals_screen.dart';
import '../screens/radar_screen.dart';
import '../theme/app_theme.dart';

/// Three-tab mission shell with a Surface Slate navigation bar and cyan
/// active indicators.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = <Widget>[
    IntakeScreen(),
    RadarScreen(),
    ManualsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          HapticFeedback.lightImpact();
          setState(() => _selectedIndex = index);
        },
        backgroundColor: AppColors.surfaceSlate,
        indicatorColor: AppColors.tacticalCyan,
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.medical_services_outlined),
            selectedIcon: Icon(Icons.medical_services),
            label: 'TRIAGE INTAKE',
          ),
          NavigationDestination(
            icon: Icon(Icons.radar),
            label: 'BLE RADAR',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'MANUALS',
          ),
        ],
      ),
    );
  }
}
