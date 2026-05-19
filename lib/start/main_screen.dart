import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'about_screen.dart';
import 'notification_screen.dart';
import 'favorite_screen.dart';
import 'search_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),      
    const SearchScreen(),     
    const FavoriteScreen(),   
    const NotificationScreen(), 
    const AboutScreen(),     
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: _screens[_selectedIndex], 
      bottomNavigationBar: _buildBottomAppBar(),
    );
  }

  Widget _buildBottomAppBar() {
    return BottomAppBar(
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, "Home", 0),
          _buildNavItem(Icons.search, "Search", 1),
          _buildNavItem(Icons.favorite, "Favorite", 2),
          _buildNavItem(Icons.notifications, "Notification", 3),
          _buildNavItem(Icons.more_horiz, "About Us", 4),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = _selectedIndex == index;
    // Pink accent color for the active tab[cite: 7]
    Color activeColor = const Color(0xFFE91E63); 

    return InkWell(
      onTap: () {
        // 4. Clicking triggers the state change to swap the screen[cite: 7]
        setState(() {
          _selectedIndex = index; 
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon, 
            color: isSelected ? activeColor : Colors.grey
          ),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? activeColor : Colors.grey,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}