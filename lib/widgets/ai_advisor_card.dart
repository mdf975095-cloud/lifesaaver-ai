import 'package:flutter/material.dart';
import '../services/task_service.dart';

class AIAdvisorCard extends StatelessWidget {
  const AIAdvisorCard({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = TaskService.tasks;

    String message;

    if (tasks.isEmpty) {
      message =
          "You're all caught up! Create your first task to get personalized AI recommendations.";
    } else {
      final critical =
          tasks.where((t) => t.priority.contains("Critical")).length;
      final high =
          tasks.where((t) => t.priority.contains("High")).length;

      if (critical > 0) {
        message =
            "⚠️ You have $critical critical task(s). Complete them immediately to avoid missing deadlines.";
      } else if (high > 0) {
        message =
            "🔥 You have $high high-priority task(s). Try to finish them today.";
      } else {
        message =
            "✅ Nice work! Your tasks are under control. Stay consistent.";
      }
    }

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.psychology,
              size: 42,
              color: Colors.deepPurple,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "AI Advisor",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    message,
                    style: const TextStyle(fontSize: 16),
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