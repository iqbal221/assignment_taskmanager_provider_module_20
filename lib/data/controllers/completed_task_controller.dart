import 'package:assignment_taskmanager_module_20/data/models/task_model.dart';

import 'package:assignment_taskmanager_module_20/data/services/api_caller.dart';
import 'package:assignment_taskmanager_module_20/data/utils/urls.dart';
import 'package:flutter/material.dart';

class CompletedTaskController extends ChangeNotifier {
  bool _completedTaskInProgress = false;

  bool get completedTaskInProgress => _completedTaskInProgress;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<TaskModel> _completedTaskList = [];
  List<TaskModel> get completedTaskList => _completedTaskList;

  Future<bool> getCompletedTaskList() async {
    bool isSuccess = false;

    _completedTaskInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.completedTaskListUrl,
    );
    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData["data"]) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _completedTaskList = list;
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _completedTaskInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}
