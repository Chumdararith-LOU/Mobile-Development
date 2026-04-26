import 'package:flutter/material.dart';
import 'screens/profile_screen.dart'; // Import the screen we just made

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layout Nav Lab',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Set the home property to our new ProfileScreen
      home: const ProfileScreen(), 
    );
  }
}