import 'package:assignment_taskmanager_module_20/data/controllers/cancelled_task_controller.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/task_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CancelledTaskScreen extends StatefulWidget {
  const CancelledTaskScreen({super.key});

  @override
  State<CancelledTaskScreen> createState() => _CancelledTaskScreenState();
}

class _CancelledTaskScreenState extends State<CancelledTaskScreen> {
  @override
  void initState() {
    super.initState();

    // Fetch data as soon as the dashboard opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final taskController = context.read<CancelledTaskController>();
      taskController.getCancelledTaskList();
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
              child: Consumer<CancelledTaskController>(
                builder: (context, cancelledTaskController, child) {
                  return Visibility(
                    visible:
                        cancelledTaskController.cancelledTaskInProgress ==
                        false,
                    replacement: Center(child: CircularProgressIndicator()),
                    child: ListView.separated(
                      itemCount:
                          cancelledTaskController.cancelledTaskList.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          taskModel:
                              cancelledTaskController.cancelledTaskList[index],
                          refreshParent: () {
                            context
                                .read<CancelledTaskController>()
                                .getCancelledTaskList();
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
