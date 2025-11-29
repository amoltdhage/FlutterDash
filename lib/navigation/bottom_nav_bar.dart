import 'package:flutter/material.dart';
import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import '../core/app_colors.dart';

class BottomNavBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  final _controller = NotchBottomBarController(index: 0);

  @override
  void initState() {
    super.initState();
    _controller.index = widget.currentIndex;
  }

  @override
  void didUpdateWidget(BottomNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _controller.index = widget.currentIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: AnimatedNotchBottomBar(
            notchBottomBarController: _controller,
            color: AppColors.primary,
            showLabel: true,
            kBottomRadius: 24,
            kIconSize: 24.0,
            notchColor: Colors.white,
            itemLabelStyle: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
            removeMargins: true,
            bottomBarItems: const [
              BottomBarItem(
                inActiveItem: Icon(Icons.home_outlined, color: Colors.white70),
                activeItem: Icon(Icons.home_filled, color: Colors.blue),
                itemLabel: 'Home',
              ),
              BottomBarItem(
                inActiveItem: Icon(Icons.search_outlined, color: Colors.white70),
                activeItem: Icon(Icons.search, color: Colors.blue),
                itemLabel: 'Search',
              ),
              BottomBarItem(
                inActiveItem: Icon(Icons.person_outlined, color: Colors.white70),
                activeItem: Icon(Icons.person, color: Colors.blue),
                itemLabel: 'ProfileScreen',
              ),
              BottomBarItem(
                inActiveItem: Icon(Icons.settings_outlined, color: Colors.white70),
                activeItem: Icon(Icons.settings, color: Colors.blue),
                itemLabel: 'Settings',
              ),
            ],
            onTap: (index) {
              widget.onTap(index);
            },
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}