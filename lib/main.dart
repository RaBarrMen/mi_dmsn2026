import 'package:dmysn2026/listeners/value_listener.dart';
import 'package:dmysn2026/screens/dashboard_screen.dart';
import 'package:dmysn2026/screens/list_cast_screen.dart';
import 'package:dmysn2026/screens/login_screen.dart';
import 'package:dmysn2026/utils/theme_app.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: ValueListener.isDarkMode,
      builder: (context, value, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: LoginScreen(),
          routes:{ 
            "/dash": (context) => const DashboardScreen(),
            "/cast": (context) => const ListCastScreen()  
          },
          theme: value ? ThemeApp.WarmTheme() : ThemeData.light(),
        );
      }
    );
  }
}