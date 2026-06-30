import 'package:flutter/material.dart';

import '../../services/task_service.dart';
import '../../services/gemini_service.dart';

class PlanDayScreen extends StatefulWidget {
  const PlanDayScreen({super.key});

  @override
  State<PlanDayScreen> createState() => _PlanDayScreenState();
}

class _PlanDayScreenState extends State<PlanDayScreen> {
  String aiPlan = "Generating your AI schedule...";
  bool loading = true;

  @override
  void initState() {
    super.initState();
    generatePlan();
  }

  Future<void> generatePlan() async {
    String prompt = """
You are an expert productivity coach.

Create the best schedule for today.

These are my tasks:

""";

    for (final task in TaskService.tasks) {
      prompt += """
Task: ${task.title}
Description: ${task.description}
Priority: ${task.priority}
Deadline: ${task.deadline}

""";
    }

    prompt += """

Create a timetable.

Explain WHY each task should be done in that order.

Use bullet points.

Keep it concise.

""";

    final response = await GeminiService.askAI(prompt);

    setState(() {
      aiPlan = response;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🤖 Gemini AI Planner"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: loading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                child: SelectableText(
                  aiPlan,
                  style: const TextStyle(
                    fontSize: 18,
                    height: 1.6,
                  ),
                ),
              ),
      ),
    );
  }
}