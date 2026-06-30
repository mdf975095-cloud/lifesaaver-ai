import '../models/task.dart';

class AIAnalyzer {
  static String analyze(List<Task> tasks) {
    if (tasks.isEmpty) {
      return "You're all caught up! Create your first task and I'll build your daily plan.";
    }

    final pending = tasks.where((t) => !t.completed).toList();

    if (pending.isEmpty) {
      return "🎉 Amazing! You've completed every task for today.";
    }

    pending.sort((a, b) {
      int priority(String p) {
        if (p.contains("Critical")) return 0;
        if (p.contains("High")) return 1;
        if (p.contains("Medium")) return 2;
        return 3;
      }

      int pa = priority(a.priority);
      int pb = priority(b.priority);

      if (pa != pb) {
        return pa.compareTo(pb);
      }

      return a.deadline.compareTo(b.deadline);
    });

    final top = pending.first;

    final days = top.deadline.difference(DateTime.now()).inDays;

    String risk;

    if (days <= 0) {
      risk = "HIGH 🔴";
    } else if (days <= 1) {
      risk = "MEDIUM 🟠";
    } else {
      risk = "LOW 🟢";
    }

    return """
Today's Focus

📌 ${top.title}

Reason:
• Highest priority task
• Earliest deadline

Risk if delayed:
$risk

Recommendation:
Start working on this task first.
""";
  }
}