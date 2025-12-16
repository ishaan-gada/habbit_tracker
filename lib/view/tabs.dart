import 'package:flutter/material.dart';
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
      // Custom Bottom Navigation Bar container
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        // Add padding here to make the white container bigger than the items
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
        // Use a Row instead of BottomNavigationBar for full customization
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Home Tab Item
            GestureDetector(
              onTap: () => _onItemTapped(0),
              child: _buildIcon(Icons.home, 'Home', 0),
            ),
            // Progress Tab Item
            GestureDetector(
              onTap: () => _onItemTapped(1),
              child: _buildIcon(Icons.show_chart, 'Progress', 1),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build the animated icon widget
  Widget _buildIcon(IconData icon, String label, int index) {
    bool isSelected = _selectedIndex == index;
    return AnimatedContainer(
      // Height is set to ensure the container wraps the content nicely
      height: 50,
      duration: const Duration(milliseconds: 300),
      // Increase horizontal padding for the selected item to make the pill longer
      padding: isSelected
          ? const EdgeInsets.symmetric(horizontal: 20, vertical: 10)
          : const EdgeInsets.all(10),
      decoration: isSelected
          ? BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(30),
            )
          : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? Colors.white : Colors.grey),
          // Only show the label and spacing if selected
          if (isSelected) const SizedBox(width: 8),
          if (isSelected)
            Text(label, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
