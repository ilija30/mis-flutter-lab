import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/date_utils.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final accent = isPast ? Colors.grey.shade600 : Colors.indigo;
    final background = isPast ? Colors.grey.shade200 : Colors.lightBlue.shade50;
    final textColor = isPast ? Colors.grey.shade700 : Colors.black87;

    return Card(
      color: background,
      elevation: isPast ? 1 : 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: accent.withValues(alpha: 0.4)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.school, color: accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                  ),
                  _StatusChip(isPast: isPast),
                ],
              ),
              const SizedBox(height: 10),
              _InfoRow(
                icon: Icons.calendar_today,
                text: formatDate(exam.dateTime),
                color: accent,
                textColor: textColor,
              ),
              _InfoRow(
                icon: Icons.access_time,
                text: formatTime(exam.dateTime),
                color: accent,
                textColor: textColor,
              ),
              _InfoRow(
                icon: Icons.meeting_room,
                text: exam.rooms.join(', '),
                color: accent,
                textColor: textColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  final Color textColor;

  const _InfoRow({
    required this.icon,
    required this.text,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: TextStyle(color: textColor)),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final bool isPast;

  const _StatusChip({required this.isPast});

  @override
  Widget build(BuildContext context) {
    final color = isPast ? Colors.grey : Colors.green;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPast ? Icons.check_circle : Icons.schedule,
            size: 14,
            color: color.shade700,
          ),
          const SizedBox(width: 4),
          Text(
            isPast ? 'Поминат' : 'Претстоен',
            style: TextStyle(fontSize: 12, color: color.shade700),
          ),
        ],
      ),
    );
  }
}
