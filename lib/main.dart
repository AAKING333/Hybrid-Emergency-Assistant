import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'presentation/navigation/main_navigation.dart';
import 'presentation/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: RescueAgentApp()));
}

/// Application root: high-contrast industrial dark theme and mission tabs.
class RescueAgentApp extends StatelessWidget {
  const RescueAgentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RescueAgent',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const MainNavigation(),
    );
  }
}
