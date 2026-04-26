import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum UiState { loading, empty, error, data }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UiState _currentState = UiState.data;

  void _cycleState() {
    setState(() {
      int nextIndex = (_currentState.index + 1) % UiState.values.length;
      _currentState = UiState.values[nextIndex];
    });
  }

  Widget _buildCatalogBody(UiState state) {
    switch (state) {
      case UiState.loading:
        return const Center(child: CircularProgressIndicator());
      case UiState.empty:
        return const Center(
          child: Text('No products found 📭', style: TextStyle(fontSize: 18)),
        );
      case UiState.error:
        return const Center(
          child: Text('Something went wrong ❌', style: TextStyle(fontSize: 18, color: Colors.red)),
        );
      case UiState.data:
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemCount: 4, // 4 dummy products
          itemBuilder: (context, index) {
            final productId = index + 1;
            return Card(
              elevation: 2,
              child: InkWell(
                // Tap a card to go to our detail screen!
                onTap: () => context.push('/home/item/$productId'),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.inventory, size: 48, color: Colors.blue),
                    const SizedBox(height: 8),
                    Text('Product #$productId', style: const TextStyle(fontWeight: FontWeight.bold)),
                    const Text('\$99.99'),
                  ],
                ),
              ),
            );
          },
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Catalog - ${_currentState.name.toUpperCase()}')),
      body: _buildCatalogBody(_currentState),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _cycleState,
        icon: const Icon(Icons.swap_horiz),
        label: const Text('Toggle State'),
      ),
    );
  }
}