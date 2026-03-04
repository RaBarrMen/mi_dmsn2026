import 'package:dmysn2026/listeners/value_listener.dart';
import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  var _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
      ),
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: _currentIndex,
        onTap: (i) {
          setState(() => _currentIndex = i);
          switch (i) {
            case 0: Navigator.pushNamed(context, "/cast");              break;
            case 3: ValueListener.isDarkMode.value = !ValueListener.isDarkMode.value;
          }
        },
        items: [
          /// Home
            SalomonBottomBarItem(
              icon: Icon(Icons.home),
              title: Text("Cast"),
              selectedColor: Colors.purple,
            ),

            /// Likes
            SalomonBottomBarItem(
              icon: Icon(Icons.favorite_border),
              title: Text("Likes"),
              selectedColor: Colors.pink,
            ),

            /// Search
            SalomonBottomBarItem(
              icon: Icon(Icons.search),
              title: Text("Search"),
              selectedColor: Colors.orange,
            ),

            /// Profile
            SalomonBottomBarItem(
              icon: ValueListenableBuilder(
                valueListenable: ValueListener.isDarkMode,
                builder: (context, value, _) {
                  return Icon(value ? Icons.light_mode : Icons.dark_mode);
                }
              ),
              title: Text("Profile"),
              selectedColor: Colors.teal,
            ),
        ],
      
      ),
    );
  }
}