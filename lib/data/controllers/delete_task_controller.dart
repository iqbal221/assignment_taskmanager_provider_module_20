import 'package:assignment_taskmanager_module_20/data/services/api_caller.dart';
import 'package:assignment_taskmanager_module_20/data/utils/urls.dart';
import 'package:flutter/material.dart';

class DeleteTaskController extends ChangeNotifier {
  bool _deleteTaskInProgress = false;

  bool get deleteTaskInProgress => _deleteTaskInProgress;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool> deleteTask(String id) async {
    bool isSuccess = false;

    _deleteTaskInProgress = true;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.deleteTaskUrl(id),
    );

    if (response.isSuccess) {
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _deleteTaskInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}
