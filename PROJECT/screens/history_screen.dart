import 'package:flutter/material.dart';
import '../models/mood.dart';

class HistoryScreen extends StatelessWidget {
  final List<Mood> moods;

  const HistoryScreen({super.key, required this.moods});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mood History')),
      body: moods.isEmpty
          ? const Center(child: Text('No mood history yet'))
          : ListView.builder(
              itemCount: moods.length,
              itemBuilder: (context, index) {
                final mood = moods[index];
                return ListTile(
                  leading: Text(
                    mood.emoji,
                    style: const TextStyle(fontSize: 28),
                  ),
                  title: Text(mood.note),
                  subtitle: Text(
                    '${mood.dayName}-'
                    '${mood.date.year}-${mood.date.month.toString().padLeft(2, '0')}-${mood.date.day.toString().padLeft(2, '0')}',
                  ),
                );
              },
            ),
    );
  }
}
