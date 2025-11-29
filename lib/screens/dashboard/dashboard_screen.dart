import 'package:flutter/material.dart';
import '../../navigation/bottom_nav_bar.dart';
import '../../widgets/custom_app_bar.dart';
import '../home/home_screen.dart';
import '../search/search_screen.dart';
import '../profile/profile_screen.dart';
import '../settings/settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int activeIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),
    const SearchScreen(),
    const ProfileScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "FlutterDash"),
      body: screens[activeIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: activeIndex,
        onTap: (index) => setState(() => activeIndex = index),
      ),
    );
  }
}