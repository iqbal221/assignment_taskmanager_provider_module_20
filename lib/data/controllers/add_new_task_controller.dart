import 'package:assignment_taskmanager_module_20/data/models/task_model.dart';
import 'package:assignment_taskmanager_module_20/data/services/api_caller.dart';
import 'package:assignment_taskmanager_module_20/data/utils/urls.dart';
import 'package:flutter/material.dart';

class AddNewTaskController extends ChangeNotifier {
  bool _addNewTaskInProgress = false;
  bool get addNewTaskInProgress => _addNewTaskInProgress;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool> addNewTask(
    String title,
    String description,
    String status,
  ) async {
    bool isSuccess = false;

    _addNewTaskInProgress = true;
    notifyListeners();

    Map<String, dynamic> requestBody = {
      "title": title,
      "description": description,
      "status": status,
    };

    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.createTaskUrl,
      body: requestBody,
    );

    print("response: ${response}");

    isSuccess = true;

    _addNewTaskInProgress = false;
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
