import 'package:assignment_taskmanager_module_20/data/controllers/completed_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/task_manager_inheritedwidget.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/task_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key});

  @override
  State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
}

class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
  @override
  void initState() {
    super.initState();

    // Fetch data as soon as the dashboard opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final taskController = context.read<CompletedTaskController>();
      taskController.getCompletedTaskList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Expanded(
              child: Consumer<CompletedTaskController>(
                builder: (context, completedTaskController, child) {
                  return Visibility(
                    visible:
                        completedTaskController.completedTaskInProgress ==
                        false,
                    replacement: Center(child: CircularProgressIndicator()),
                    child: ListView.separated(
                      itemCount:
                          completedTaskController.completedTaskList.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          taskModel:
                              completedTaskController.completedTaskList[index],
                          refreshParent: () {
                            completedTaskController.getCompletedTaskList();
                          },
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 12);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
