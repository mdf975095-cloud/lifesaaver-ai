import '../models/task.dart';

class AIScoring {
  static int calculate(Task task) {
    int score = 0;

    // Priority score
    if (task.priority.contains("Critical")) {
      score += 60;
    } else if (task.priority.contains("High")) {
      score += 40;
    } else if (task.priority.contains("Medium")) {
      score += 20;
    } else {
      score += 10;
    }

    // Deadline score
    final days = task.deadline.difference(DateTime.now()).inDays;

    if (days <= 0) {
      score += 40;
    } else if (days <= 1) {
      score += 30;
    } else if (days <= 3) {
      score += 20;
    } else if (days <= 7) {
      score += 10;
    }

    if (score > 100) score = 100;

    return score;
  }
}