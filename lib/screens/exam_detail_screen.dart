import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/date_utils.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final accent = isPast ? Colors.grey.shade600 : Colors.indigo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: isPast ? Colors.grey.shade200 : Colors.lightBlue.shade50,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.school, size: 48, color: accent),
                  const SizedBox(height: 12),
                  Text(
                    exam.subjectName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.book, color: accent),
                  title: const Text('Предмет'),
                  subtitle: Text(exam.subjectName),
                ),
                ListTile(
                  leading: Icon(Icons.calendar_today, color: accent),
                  title: const Text('Датум'),
                  subtitle: Text(formatDate(exam.dateTime)),
                ),
                ListTile(
                  leading: Icon(Icons.access_time, color: accent),
                  title: const Text('Време'),
                  subtitle: Text(formatTime(exam.dateTime)),
                ),
                ListTile(
                  leading: Icon(Icons.meeting_room, color: accent),
                  title: const Text('Простории'),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: exam.rooms
                          .map((room) => Chip(label: Text(room)))
                          .toList(),
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(
                    isPast ? Icons.check_circle : Icons.schedule,
                    color: isPast ? Colors.grey : Colors.green,
                  ),
                  title: const Text('Статус'),
                  subtitle: Text(isPast ? 'Поминат' : 'Претстоен'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isPast ? Colors.grey.shade300 : Colors.orange.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isPast ? Colors.grey : Colors.orange),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.hourglass_bottom,
                  size: 36,
                  color: isPast ? Colors.grey.shade700 : Colors.orange.shade800,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Преостанато време',
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        formatTimeLeft(exam.dateTime),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
