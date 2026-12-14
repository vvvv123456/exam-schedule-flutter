
import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.dateTime.isBefore(DateTime.now());

    final String date =
        '${exam.dateTime.day.toString().padLeft(2, '0')}.'
        '${exam.dateTime.month.toString().padLeft(2, '0')}.'
        '${exam.dateTime.year}';

    final String time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
        '${exam.dateTime.minute.toString().padLeft(2, '0')}';

    final Color iconColor =
    isPast ? Colors.grey.shade700 : Colors.green.shade800;

    return Card(
      color: isPast ? Colors.grey.shade200 : Colors.green.shade50,
      elevation: 2,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.school,
                    color: iconColor,
                    size: 28,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: iconColor,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    color: iconColor,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(date),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    color: iconColor,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(time),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    color: iconColor,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(exam.rooms.join(', ')),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                isPast ? 'Поминат испит' : 'Претстоен испит',
                style: TextStyle(
                  color: iconColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
