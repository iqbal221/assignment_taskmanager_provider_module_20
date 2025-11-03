import 'package:assignment_taskmanager_module_20/data/controllers/add_new_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/new_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/task_manager_inheritedwidget.dart';
import 'package:assignment_taskmanager_module_20/data/services/api_caller.dart';
import 'package:assignment_taskmanager_module_20/data/utils/urls.dart';
import 'package:assignment_taskmanager_module_20/ui/widgets/app_bar.dart';
import 'package:assignment_taskmanager_module_20/ui/widgets/screen_background.dart';
import 'package:assignment_taskmanager_module_20/ui/widgets/snack_bar_message.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddNewTaskScreen extends StatefulWidget {
  const AddNewTaskScreen({super.key});

  @override
  State<AddNewTaskScreen> createState() => _AddNewTaskScreenState();
}

class _AddNewTaskScreenState extends State<AddNewTaskScreen> {
  final TextEditingController _titleTEController = TextEditingController();
  final TextEditingController _descriptionTEController =
      TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  bool _addNewTaskInProgress = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(fromUpdateProfile: false),
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formkey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 36),
                  Text(
                    "Add New Task",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    controller: _titleTEController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(hintText: ("Title")),
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return "Enter your title";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: _descriptionTEController,
                    decoration: InputDecoration(hintText: ("Description")),
                    maxLines: 6,
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return "Enter your description";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  Visibility(
                    visible: _addNewTaskInProgress == false,
                    replacement: Center(child: CircularProgressIndicator()),
                    child: FilledButton(
                      onPressed: _onTapAddButton,
                      child: Text("Add", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onTapAddButton() async {
    if (_formkey.currentState!.validate()) {
      _addNewTask();
    }
  }

  Future<void> _addNewTask() async {
    final bool isSuccess = await context
        .read<AddNewTaskController>()
        .addNewTask(
          _titleTEController.text.trim(),
          _descriptionTEController.text.trim(),
          "New",
        );

    if (isSuccess) {
      _clearTextField();
      context.read<NewTaskController>().getNewTaskList();
      context.read<NewTaskController>().getStatusCount();
      showSnackBarMessage(context, "New task has been added");
    } else {
      showSnackBarMessage(
        context,
        context.read<AddNewTaskController>().errorMessage!,
      );
    }
  }

  void _clearTextField() {
    _titleTEController.clear();
    _descriptionTEController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    _titleTEController.dispose();
    _descriptionTEController.dispose();
  }
}
