import 'package:flutter/material.dart';

import '../add_task/add_task_screen.dart';
import '../plan_day/plan_day_screen.dart';

import '../../services/task_service.dart';
import '../../ai/scheduler.dart';

import '../../widgets/ai_advisor_card.dart';
import '../../widgets/productivity_card.dart';
import '../../widgets/ai_coach_card.dart';
import '../../widgets/task_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final sortedTasks = AIScheduler.sortTasks(TaskService.tasks);

    return Scaffold(
      appBar: AppBar(
        title: const Text("LifeSaver AI"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );

          setState(() {});
        },
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const SizedBox(height: 10),

                const Text(
                  "Good Evening 👋",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Ready to save your day?",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 25),

                const AIAdvisorCard(),

                const SizedBox(height: 20),

                const ProductivityCard(),

                const SizedBox(height: 20),

                const AICoachCard(),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.auto_awesome),

                    label: const Text("✨ Plan My Day"),

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PlanDayScreen(),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 25),

                if (sortedTasks.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Center(
                      child: Text(
                        "No Tasks Yet",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: sortedTasks.length,
                    itemBuilder: (context, index) {
                      final task = sortedTasks[index];

                      return TaskCard(
                        task: task,
                        index: TaskService.tasks.indexOf(task),
                        onRefresh: () {
                          setState(() {});
                        },
                      );
                    },
                  ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}