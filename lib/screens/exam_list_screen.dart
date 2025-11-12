import 'package:flutter/material.dart';
import '../models/exam.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //hardcoded predmeti
    final List<Exam> exams = [
      Exam(subjectName: 'Формални јазици и автомати', dateTime: DateTime(2024, 11, 12, 9, 30), rooms: ['B1', 'B2']),
      Exam(subjectName: 'Машинско учење', dateTime: DateTime(2025, 1, 8, 8, 0), rooms: ['B1']),
      Exam(subjectName: 'Бази на податоци', dateTime: DateTime(2025, 4, 30, 11, 0), rooms: ['Lab 2']),
      Exam(subjectName: 'Основи на роботиката', dateTime: DateTime(2025, 3, 25, 14, 30), rooms: ['Lab 215']),
      Exam(subjectName: 'Податочно рударство', dateTime: DateTime(2025, 9, 8, 10, 0), rooms: ['B3']),
      Exam(subjectName: 'Линеарна алгебра и примени', dateTime: DateTime(2026, 11, 28, 20, 0), rooms: ['Lab 1']),
      Exam(subjectName: 'Вовед во биоинформатиката', dateTime: DateTime(2026, 4, 18, 18, 30), rooms: ['B2.2']),
      Exam(subjectName: 'Машинска визија', dateTime: DateTime(2026, 7, 30, 13, 0), rooms: ['Lab 2']),
      Exam(subjectName: 'Програмски парадигми', dateTime: DateTime(2026, 8, 10, 10, 30), rooms: ['B1']),
      Exam(subjectName: 'Тимски проект', dateTime: DateTime(2026, 5, 31, 8, 0), rooms: ['Lab 138']),
    ];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 226044'),
      ),
      body: GridView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          final color = exam.dateTime.difference(DateTime.now()).isNegative ? Colors.red[100] : Colors.green[100];
          return Card(
            color: color,
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.school),
              title: Text(exam.subjectName, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                  '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year} - ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')} ${exam.rooms}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 15),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExamDetailScreen(exam: exam),
                  ),
                );
              },
            ),
          );
        }, gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          childAspectRatio: 190/24
      ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.indigoAccent,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Вкупно испити: ${exams.length}',
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
