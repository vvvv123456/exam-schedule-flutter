
import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();

    final bool isPast = exam.dateTime.isBefore(now);

    final Duration remainingTime = isPast
        ? Duration.zero
        : exam.dateTime.difference(now);

    final int days = remainingTime.inDays;
    final int hours = remainingTime.inHours % 24;

    final String date =
        '${exam.dateTime.day.toString().padLeft(2, '0')}.'
        '${exam.dateTime.month.toString().padLeft(2, '0')}.'
        '${exam.dateTime.year}';

    final String time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
        '${exam.dateTime.minute.toString().padLeft(2, '0')}';

    final Color statusColor = isPast
        ? Colors.grey.shade700
        : Colors.green.shade800;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: const Color(0xFF344B80),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.school,
              size: 80,
              color: Color(0xFF344B80),
            ),
            const SizedBox(height: 16),
            Text(
              exam.subjectName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(
                      Icons.calendar_today,
                      color: Color(0xFF344B80),
                    ),
                    title: const Text('Датум на испит'),
                    subtitle: Text(date),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(
                      Icons.access_time,
                      color: Color(0xFF344B80),
                    ),
                    title: const Text('Време'),
                    subtitle: Text(time),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(
                      Icons.location_on,
                      color: Color(0xFF344B80),
                    ),
                    title: const Text('Простории'),
                    subtitle: Text(exam.rooms.join(', ')),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: isPast
                    ? Colors.grey.shade200
                    : Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Icon(
                    isPast ? Icons.event_available : Icons.timer,
                    size: 48,
                    color: statusColor,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isPast
                        ? 'Испитот е поминат'
                        : 'Преостанато време до испитот',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: statusColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$days дена, $hours часа',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
