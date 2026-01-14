class Mood {
  final String emoji;
  final String note;
  final DateTime date;

  Mood({required this.emoji, required this.note, required this.date});

  String get dayName {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return days[date.weekday - 1];
  }
}
