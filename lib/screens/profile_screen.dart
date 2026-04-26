import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      // LayoutBuilder reads parent width constraints [cite: 336]
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600; // Breakpoint logic [cite: 606]

          if (isWide) {
            // 2-column layout for wider screens
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1, 
                  child: _buildProfileCard(),
                ),
                Expanded(
                  flex: 2, 
                  child: _buildActivityFeed(),
                ),
              ],
            );
          } else {
            // 1-column layout for compact screens (< 600px)
            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildProfileCard(),
                  _buildActivityFeed(),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  // --- UI Components ---

  Widget _buildProfileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      color: Colors.blue.withOpacity(0.1),
      child: const Column(
        children: [
          CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
          SizedBox(height: 16),
          Text('Alex Developer', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('alex@flutter.dev', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildActivityFeed() {
    return ListView.builder(
      shrinkWrap: true, 
      physics: const NeverScrollableScrollPhysics(), // Prevents nested scroll conflicts [cite: 569]
      itemCount: 15,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.check_circle, color: Colors.green),
          title: Text('Completed Lab Task #${index + 1}'),
          subtitle: const Text('Just now'),
        );
      },
    );
  }
}