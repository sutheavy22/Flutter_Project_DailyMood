import 'package:flutter/material.dart';
import '../models/mood.dart';
import '../widgets/bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  final List<Mood> moods;

  const ProfileScreen({super.key, required this.moods});

  @override
  Widget build(BuildContext context) {
    final totalMoods = moods.length;
    final lastDate = moods.isEmpty
        ? '-'
        : '${moods.last.date.year}-${moods.last.date.month.toString().padLeft(2, '0')}-${moods.last.date.day.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),

            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.deepPurple.shade100,
              child: const Icon(
                Icons.person,
                size: 40,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'SUTHEAVY',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 32),

            _infoTile(
              icon: Icons.bar_chart,
              title: 'Total moods recorded',
              value: totalMoods.toString(),
            ),

            const SizedBox(height: 12),

            _infoTile(
              icon: Icons.calendar_today,
              title: 'Last mood date',
              value: lastDate,
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNav(
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) Navigator.pop(context);
        },
      ),
    );
  }

  Widget _infoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 12),
          Text(title),
          const Spacer(),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
