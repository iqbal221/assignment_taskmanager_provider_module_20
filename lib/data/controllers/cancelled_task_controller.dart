import 'package:assignment_taskmanager_module_20/data/models/task_model.dart';

import 'package:assignment_taskmanager_module_20/data/services/api_caller.dart';
import 'package:assignment_taskmanager_module_20/data/utils/urls.dart';
import 'package:flutter/material.dart';

class CancelledTaskController extends ChangeNotifier {
  bool _cancelledTaskInProgress = false;

  bool get cancelledTaskInProgress => _cancelledTaskInProgress;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<TaskModel> _cancelledTaskList = [];
  List<TaskModel> get cancelledTaskList => _cancelledTaskList;

  Future<bool> getCancelledTaskList() async {
    bool isSuccess = false;

    _cancelledTaskInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.cancelledTaskListUrl,
    );
    if (response.isSuccess) {
      List<TaskModel> list = [];
      for (Map<String, dynamic> jsonData in response.responseData["data"]) {
        list.add(TaskModel.fromJson(jsonData));
      }
      _cancelledTaskList = list;
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _cancelledTaskInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}
