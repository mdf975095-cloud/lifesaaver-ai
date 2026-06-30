import '../models/task.dart';

class AIPlanner {
  static List<Task> generatePlan(List<Task> tasks) {
    List<Task> sorted = List.from(tasks);

    sorted.sort((a, b) {
      int value(String p) {
        if (p.contains("Critical")) return 0;
        if (p.contains("High")) return 1;
        if (p.contains("Medium")) return 2;
        return 3;
      }

      int pa = value(a.priority);
      int pb = value(b.priority);

      if (pa != pb) {
        return pa.compareTo(pb);
      }

      return a.deadline.compareTo(b.deadline);
    });

    return sorted;
  }
}