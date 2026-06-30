import 'package:flutter/material.dart';
import '../services/task_service.dart';

class ProductivityCard extends StatelessWidget {
  const ProductivityCard({super.key});

  @override
  Widget build(BuildContext context) {
    final total = TaskService.tasks.length;

    final critical = TaskService.tasks
        .where((t) => t.priority.contains("Critical"))
        .length;

    final high = TaskService.tasks
        .where((t) => t.priority.contains("High"))
        .length;

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "📊 Productivity",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatBox("Tasks", total.toString(), Colors.blue),
                _StatBox("Critical", critical.toString(), Colors.red),
                _StatBox("High", high.toString(), Colors.orange),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatBox(
    this.title,
    this.value,
    this.color,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 6),
        Text(title),
      ],
    );
  }
}