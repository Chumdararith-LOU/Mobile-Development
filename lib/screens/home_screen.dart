import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home - Catalog')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.push('/home/item/42'),
          child: const Text('View Product #42'),
        ),
      ),
    );
  }
}