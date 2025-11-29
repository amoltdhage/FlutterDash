import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'screens/dashboard/dashboard_screen.dart';

void main() {
  runApp(const FlutterDash());
}

class FlutterDash extends StatelessWidget {
  const FlutterDash({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlutterDash',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const DashboardScreen(),
    );
  }
}