import 'package:assignment_taskmanager_module_20/data/services/api_caller.dart';
import 'package:assignment_taskmanager_module_20/data/utils/urls.dart';
import 'package:flutter/material.dart';

class UpdateTaskController extends ChangeNotifier {
  bool _updateTaskInProgress = false;

  bool get updateTaskInProgress => _updateTaskInProgress;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool> updateTask(String id, String status) async {
    bool isSuccess = false;

    _updateTaskInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.updateTaskStatusUrl(id, status),
    );

    if (response.isSuccess) {
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _updateTaskInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}
