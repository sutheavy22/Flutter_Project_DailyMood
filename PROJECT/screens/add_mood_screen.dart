import 'package:flutter/material.dart';
import '../models/mood.dart';

class AddMoodScreen extends StatefulWidget {
  final String selectedEmoji;

  const AddMoodScreen({super.key, required this.selectedEmoji});

  @override
  State<AddMoodScreen> createState() => _AddMoodScreenState();
}

class _AddMoodScreenState extends State<AddMoodScreen> {
  final TextEditingController noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Mood')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                widget.selectedEmoji,
                style: const TextStyle(fontSize: 60),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Note'),
            const SizedBox(height: 8),
            TextField(
              controller: noteController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'How do you feel?',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  final mood = Mood(
                    emoji: widget.selectedEmoji,
                    note: noteController.text,
                    date: DateTime.now(),
                  );
                  Navigator.pop(context, mood);
                },
                child: const Text('Add Mood'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
