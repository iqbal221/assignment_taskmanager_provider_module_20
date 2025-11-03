import 'package:assignment_taskmanager_module_20/data/models/task_model.dart';
import 'package:assignment_taskmanager_module_20/data/models/task_status_count_model.dart';
import 'package:assignment_taskmanager_module_20/data/services/api_caller.dart';
import 'package:assignment_taskmanager_module_20/data/utils/urls.dart';
import 'package:flutter/material.dart';

class NewTaskController extends ChangeNotifier {
  bool _statusCountInProgress = false;
  bool get statusCountInProgress => _statusCountInProgress;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<TaskStatusCountModel> _statusCountList = [];
  List<TaskStatusCountModel> get statusCountList => _statusCountList;

  Future<bool> getStatusCount() async {
    bool isSuccess = false;

    _statusCountInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.taskStatusCountUrl,
    );
    if (response.isSuccess) {
      List<TaskStatusCountModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData["data"]) {
        list.add(TaskStatusCountModel.fromJson(jsonData));
      }
      _statusCountList = list;
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _statusCountInProgress = false;
    notifyListeners();

    return isSuccess;
  }

  // new task list

  bool _newTaskInProgress = false;
  bool get newTaskInProgress => _newTaskInProgress;

  List<TaskModel> _newTaskList = [];
  List<TaskModel> get newTaskList => _newTaskList;

  Future<bool> getNewTaskList() async {
    bool isSuccess = false;

    _newTaskInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.newTaskListUrl,
    );
    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData["data"]) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _newTaskList = list;
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _newTaskInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}
