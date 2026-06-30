import '../models/task.dart';

class AIRiskPredictor {
  static int calculateRisk(Task task) {
    final days = task.deadline.difference(DateTime.now()).inDays;

    if (days <= 0) return 95;
    if (days == 1) return 80;
    if (days <= 3) return 60;
    if (days <= 7) return 35;

    return 10;
  }
}