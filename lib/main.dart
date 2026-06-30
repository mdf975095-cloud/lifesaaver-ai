import 'package:flutter/material.dart';
import 'package:lifesaver_ai/screens/dashboard/dashboard_screen.dart';

void main() {
  runApp(const LifeSaverAI());
}

class LifeSaverAI extends StatelessWidget {
  const LifeSaverAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LifeSaver AI',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0B0F19),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.dark,
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}