import 'package:flutter/material.dart';
import '../models/mood.dart';
import '../data/mood_data.dart';

class MoodChartWidget extends StatelessWidget {
  final List<Mood> moods;

  const MoodChartWidget({super.key, required this.moods});

  @override
  Widget build(BuildContext context) {
    final data = moodFrequency(moods);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Mood Chart',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          ...data.entries.map(
            (e) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Text(e.key, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: e.value / moods.length,
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(e.value.toString()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
