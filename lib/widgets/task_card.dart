import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/task_service.dart';
import '../ai/scoring.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final int index;
  final VoidCallback onRefresh;

  const TaskCard({
    super.key,
    required this.task,
    required this.index,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final score = AIScoring.calculate(task);

    Color scoreColor;

    if (score >= 90) {
      scoreColor = Colors.red;
    } else if (score >= 70) {
      scoreColor = Colors.orange;
    } else if (score >= 40) {
      scoreColor = Colors.amber;
    } else {
      scoreColor = Colors.green;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(
                  value: task.completed,
                  onChanged: (value) {
                    task.completed = value ?? false;
                    onRefresh();
                  },
                ),
                Expanded(
                  child: Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      decoration: task.completed
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              task.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 14),
            Chip(
              avatar: const Icon(
                Icons.flag,
                color: Colors.white,
                size: 18,
              ),
              backgroundColor: Colors.deepPurple,
              label: Text(
                task.priority,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  Icons.psychology,
                  color: scoreColor,
                ),
                const SizedBox(width: 8),
                Text(
                  "AI Score: $score/100",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: scoreColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              "📅 ${task.deadline.day}/${task.deadline.month}/${task.deadline.year}",
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text("Why?"),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text("🧠 AI Explanation"),
                          content: Text(
                            """
AI Score: $score

Reason

• ${task.priority}
• Deadline approaching
• Completing this task first reduces future workload.

Recommendation

Start this task now.
""",
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    TaskService.tasks.removeAt(index);
                    onRefresh();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}