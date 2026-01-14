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
        : '${moods.last.date.year}-'
              '${moods.last.date.month.toString().padLeft(2, '0')}-'
              '${moods.last.date.day.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        /// 👈 FIX: make page scrollable
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Center(
              child: CircleAvatar(
                radius: 40,
                child: Icon(Icons.person, size: 40),
              ),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                'SUTHEAVY',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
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
            const SizedBox(height: 24),

            if (moods.isNotEmpty) _buildMoodChart(moods),

            /// 👈 NO Expanded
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

  Widget _buildMoodChart(List<Mood> moods) {
    final Map<String, int> frequency = {
      '😄': 0,
      '😐': 0,
      '😢': 0,
      '😡': 0,
      '😴': 0,
    };

    for (var mood in moods) {
      if (frequency.containsKey(mood.emoji)) {
        frequency[mood.emoji] = frequency[mood.emoji]! + 1;
      }
    }

    final int total = moods.isEmpty ? 1 : moods.length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Mood Chart',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          ...frequency.entries.map((entry) {
            final percent = entry.value / total;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Text(entry.key, style: const TextStyle(fontSize: 28)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: percent,
                      minHeight: 10,
                      backgroundColor: Colors.blue.shade100,
                      valueColor: const AlwaysStoppedAnimation(Colors.blue),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    entry.value.toString(),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
