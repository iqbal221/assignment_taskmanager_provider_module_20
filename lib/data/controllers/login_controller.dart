import 'package:assignment_taskmanager_module_20/data/controllers/auth_controller.dart';
import 'package:assignment_taskmanager_module_20/data/models/user.model.dart';
import 'package:assignment_taskmanager_module_20/data/services/api_caller.dart';
import 'package:assignment_taskmanager_module_20/data/utils/urls.dart';
import 'package:flutter/material.dart';

class LoginController extends ChangeNotifier {
  bool _loginInProgress = false;
  String? _errorMessage;

  bool get logInProgress => _loginInProgress;
  String? get errorMessage => _errorMessage;

  Future<bool> login(String email, String password) async {
    bool isSuccess = false;

    _loginInProgress = true;
    notifyListeners();

    Map<String, dynamic> requestBody = {"email": email, "password": password};

    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.loginUrl,
      body: requestBody,
    );

    if (response.isSuccess && response.responseData['status'] == 'success') {
      UserModel model = UserModel.fromJson(response.responseData['data']);
      String token = response.responseData['token'];

      await AuthController.saveUserData(model, token);

      _errorMessage = null;
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }
    _loginInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}
