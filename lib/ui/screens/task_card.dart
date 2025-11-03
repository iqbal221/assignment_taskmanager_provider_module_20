import 'package:assignment_taskmanager_module_20/data/controllers/delete_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/task_manager_inheritedwidget.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/update_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/models/task_model.dart';
import 'package:assignment_taskmanager_module_20/ui/widgets/snack_bar_message.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({
    super.key,
    required this.taskModel,
    required this.refreshParent,
  });

  final TaskModel taskModel;
  final VoidCallback refreshParent;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      tileColor: Colors.white,
      title: Text(
        widget.taskModel.title,
        style: TextStyle(color: Colors.black),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Text(widget.taskModel.description),
          Text(
            widget.taskModel.createdDate,
            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black),
          ),
          Row(
            children: [
              Chip(
                label: Text(widget.taskModel.status),
                backgroundColor: Colors.blue,
                labelStyle: TextStyle(color: Colors.white),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: EdgeInsets.symmetric(horizontal: 16),
              ),
              Spacer(),
              IconButton(
                onPressed: _deleteStatus,
                icon: Icon(Icons.delete, color: Colors.red),
              ),
              IconButton(
                onPressed: _showChangeStatusDialog,
                icon: Icon(Icons.edit, color: Colors.green),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showChangeStatusDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text("Change status"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                onTap: () {
                  _changeStatus("New");
                },
                title: Text("New"),
                trailing: widget.taskModel.status == "New"
                    ? Icon(Icons.done)
                    : null,
              ),
              ListTile(
                onTap: () {
                  _changeStatus("Progress");
                },
                title: Text("Progress"),
                trailing: widget.taskModel.status == "Progress"
                    ? Icon(Icons.done)
                    : null,
              ),
              ListTile(
                onTap: () {
                  _changeStatus("Cancelled");
                },
                title: Text("Cancelled"),
                trailing: widget.taskModel.status == "Cancelled"
                    ? Icon(Icons.done)
                    : null,
              ),
              ListTile(
                onTap: () {
                  _changeStatus("Completed");
                },
                title: Text("Completed"),
                trailing: widget.taskModel.status == "Completed"
                    ? Icon(Icons.done)
                    : null,
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _changeStatus(String status) async {
    if (status == widget.taskModel.status) {
      return;
    }

    Navigator.pop(context);

    final bool isSuccess = await context
        .read<UpdateTaskController>()
        .updateTask(widget.taskModel.id, status);

    if (isSuccess) {
      widget.refreshParent();
    } else {
      showSnackBarMessage(
        context,
        context.read<UpdateTaskController>().errorMessage!,
      );
    }
  }

  Future<void> _deleteStatus() async {
    final bool isSuccess = await context
        .read<DeleteTaskController>()
        .deleteTask(widget.taskModel.id);

    if (isSuccess) {
      widget.refreshParent();
    } else {
      showSnackBarMessage(
        context,
        context.read<DeleteTaskController>().errorMessage!,
      );
    }
  }
}
