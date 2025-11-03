import 'package:assignment_taskmanager_module_20/data/models/task_model.dart';

import 'package:assignment_taskmanager_module_20/data/services/api_caller.dart';
import 'package:assignment_taskmanager_module_20/data/utils/urls.dart';
import 'package:flutter/material.dart';

class ProgressTaskController extends ChangeNotifier {
  bool _progressTaskInProgress = false;

  bool get progressTaskInProgress => _progressTaskInProgress;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<TaskModel> _progressTaskList = [];
  List<TaskModel> get progressTaskList => _progressTaskList;

  Future<bool> getProgressTaskList() async {
    bool isSuccess = false;

    _progressTaskInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.progressTaskListUrl,
    );
    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData["data"]) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _progressTaskList = list;
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _progressTaskInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}
