import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text(
          'Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF4F46E5), // Indigo blue to match image
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting Text Section
              const Text(
                'Hello, Student! 👋',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                "Here's your overview",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 24),

              // Cards Section
              const Row(
                children: [
                  Expanded(
                    child: StatCard(
                      number: '12',
                      title: 'COURSES',
                      subtitle: '3 in progress',
                      bgColor: Color(0xFFD4E5FF),
                      numberColor: Color(0xFF143B86),
                      titleColor: Color(0xFF3B82F6),
                      iconBgColor: Color(0xFFBBD2F8),
                      emojiIcon: '📚',
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: StatCard(
                      number: '3.8',
                      title: 'GPA',
                      subtitle: 'Top 15%',
                      bgColor: Color(0xFFFFD9E8),
                      numberColor: Color(0xFF861448),
                      titleColor: Color(0xFFEC4899),
                      iconBgColor: Color(0xFFFBCFE8),
                      emojiIcon: '🏆',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Bottom Section: 3 ListTile items in a Column
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      leading: _buildListIcon(Icons.access_time, const Color(0xFFEEF2FF), const Color(0xFF94A3B8)),
                      title: const Text('Recent Activity', style: TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: const Text('2 new updates', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                    ),
                    const Divider(height: 1, color: Color(0xFFF1F5F9), indent: 16, endIndent: 16),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      leading: _buildListIcon(Icons.edit_document, const Color(0xFFFFF7E6), Colors.orangeAccent),
                      title: const Text('Assignments', style: TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: const Text('3 pending', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                    ),
                    const Divider(height: 1, color: Color(0xFFF1F5F9), indent: 16, endIndent: 16),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      leading: _buildListIcon(Icons.settings, const Color(0xFFF1F5F9), const Color(0xFF64748B)),
                      title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: const Text('Profile & prefs', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to generate the rounded icons for the ListTiles
  Widget _buildListIcon(IconData icon, Color bgColor, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: iconColor),
    );
  }
}