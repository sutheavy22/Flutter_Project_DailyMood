import '../models/mood.dart';

List<Mood> moodList = [];

Map<String, int> moodFrequency(List<Mood> moods) {
  final Map<String, int> frequency = {};
  for (var mood in moods) {
    frequency[mood.emoji] = (frequency[mood.emoji] ?? 0) + 1;
  }
  return frequency;
}

List<Mood> weeklyMoods(List<Mood> moods) {
  final now = DateTime.now();
  return moods
      .where((m) => m.date.isAfter(now.subtract(const Duration(days: 7))))
      .toList();
}
