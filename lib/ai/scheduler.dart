import '../models/task.dart';
import 'scoring.dart';

class AIScheduler {
  static List<Task> sortTasks(List<Task> tasks) {
    List<Task> sorted = List.from(tasks);

    sorted.sort(
      (a, b) =>
          AIScoring.calculate(b).compareTo(AIScoring.calculate(a)),
    );

    return sorted;
  }

  static List<String> generateSchedule(List<Task> tasks) {
    List<Task> sorted = sortTasks(tasks);

    List<String> schedule = [];

    int hour = 8;

    for (final task in sorted) {
      schedule.add(
        "${hour.toString().padLeft(2, '0')}:00 • ${task.title}",
      );

      hour++;

      if (hour == 11) {
        schedule.add("11:00 • ☕ Short Break");
        hour++;
      }
    }

    return schedule;
  }
}