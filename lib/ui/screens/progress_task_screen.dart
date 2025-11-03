import 'package:assignment_taskmanager_module_20/data/controllers/progress_task_controller.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/task_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProgressTaskScreen extends StatefulWidget {
  const ProgressTaskScreen({super.key});

  @override
  State<ProgressTaskScreen> createState() => _ProgressTaskScreenState();
}

class _ProgressTaskScreenState extends State<ProgressTaskScreen> {
  @override
  void initState() {
    super.initState();

    // Fetch data as soon as the dashboard opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final taskController = context.read<ProgressTaskController>();
      taskController.getProgressTaskList();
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
              child: Consumer<ProgressTaskController>(
                builder: (context, progressTaskController, child) {
                  return Visibility(
                    visible:
                        progressTaskController.progressTaskInProgress == false,
                    replacement: Center(child: CircularProgressIndicator()),
                    child: ListView.separated(
                      itemCount: progressTaskController.progressTaskList.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          taskModel:
                              progressTaskController.progressTaskList[index],
                          refreshParent: () {
                            context
                                .read<ProgressTaskController>()
                                .getProgressTaskList();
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
