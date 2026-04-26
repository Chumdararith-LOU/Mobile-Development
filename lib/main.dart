import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/item_detail_screen.dart';
import 'screens/profile_screen.dart'; 

void main() {
  runApp(const MyApp());
}

final router = GoRouter(
  initialLocation: '/home', // Start at the home screen
  routes: [
    GoRoute(
      path: '/home',
      builder: (_, __) => const HomeScreen(),
    ),
    GoRoute(
      path: '/home/item/:id',
      builder: (_, state) {
        // Extracting the path parameter
        final id = state.pathParameters['id']!;
        return ItemDetailScreen(id: id);
      },
    ),
    GoRoute(
      path: '/profile',
      builder: (_, __) => const ProfileScreen(),
    )
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Change to MaterialApp.router to use go_router
    return MaterialApp.router(
      title: 'Flutter Layout Nav Lab',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      routerConfig: router, // Pass the router configuration here
    );
  }
}