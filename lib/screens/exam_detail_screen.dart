import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  String getTimeRemaining() {
    final now = DateTime.now();
    final diff = exam.dateTime.difference(now);
    if (diff.isNegative) return 'Испитот е поминат';
    final days = diff.inDays;
    final hours = diff.inHours % 24;
    return '$days дена и $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subjectName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Датум: ${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
                style: const TextStyle(fontSize: 18)),
            Text('Час: ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            const Text('Простории:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...exam.rooms.map((room) => Text('- $room', style: const TextStyle(fontSize: 16))),
            const SizedBox(height: 16),
            Text('Преостанато време: ${getTimeRemaining()}',
                style: const TextStyle(fontSize: 18, color: Colors.orangeAccent)),
          ],
        ),
      ),
    );
  }
}
