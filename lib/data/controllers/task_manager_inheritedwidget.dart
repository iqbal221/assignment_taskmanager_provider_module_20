import 'package:assignment_taskmanager_module_20/data/controllers/cancelled_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/completed_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/delete_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/login_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/new_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/progress_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/update_profile_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/update_task_controller.dart';
import 'package:flutter/material.dart';

class TaskManagerInheritedwidget extends InheritedWidget {
  final LoginController loginController;
  final NewTaskController newTaskController;
  final ProgressTaskController progressTaskController;
  final CompletedTaskController completedTaskController;
  final CancelledTaskController cancelledTaskController;
  final DeleteTaskController deleteTaskController;
  final UpdateTaskController updateTaskController;
  final UpdateProfileController updateProfileController;

  const TaskManagerInheritedwidget({
    required this.loginController,
    required this.newTaskController,
    required this.progressTaskController,
    required this.completedTaskController,
    required this.cancelledTaskController,
    required this.deleteTaskController,
    required this.updateTaskController,
    required this.updateProfileController,
    super.key,

    required super.child,
  });

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return true;
  }

  static TaskManagerInheritedwidget? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<TaskManagerInheritedwidget>();
  }
}
