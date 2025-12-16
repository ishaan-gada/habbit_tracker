import 'package:flutter/material.dart';
import 'package:habbit_tracker/constants.dart';
import 'package:habbit_tracker/view/home_screen.dart';
import 'package:habbit_tracker/view/progress_screen.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [const HomeScreen(), const ProgressScreen()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            GestureDetector(
              onTap: () => _onItemTapped(0),
              child: _buildIcon(Icons.home, 'Home', 0),
            ),
            GestureDetector(
              onTap: () => _onItemTapped(1),
              child: _buildIcon(Icons.show_chart, 'Progress', 1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(IconData icon, String label, int index) {
    bool isSelected = _selectedIndex == index;
    return AnimatedContainer(
      height: 50,
      duration: const Duration(milliseconds: 300),
      padding: isSelected
          ? const EdgeInsets.symmetric(horizontal: 20, vertical: 10)
          : const EdgeInsets.all(10),
      decoration: isSelected
          ? BoxDecoration(
              color: ThemeColors.mauve700.color,
              borderRadius: BorderRadius.circular(30),
            )
          : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? Colors.white : Colors.grey),
          if (isSelected) const SizedBox(width: 8),
          if (isSelected)
            Text(label, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
