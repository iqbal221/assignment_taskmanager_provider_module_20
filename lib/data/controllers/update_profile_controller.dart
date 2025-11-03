import 'dart:convert';

import 'package:assignment_taskmanager_module_20/data/controllers/auth_controller.dart';
import 'package:assignment_taskmanager_module_20/data/models/user.model.dart';
import 'package:assignment_taskmanager_module_20/data/services/api_caller.dart';
import 'package:assignment_taskmanager_module_20/data/utils/urls.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UpdateProfileController extends ChangeNotifier {
  bool _updateProfileInProgress = false;

  bool get updateTaskInProgress => _updateProfileInProgress;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool> updateProfile(
    String email,
    String firstName,
    String lastName,
    String mobile,
    String password,
    XFile? selectedImage,
  ) async {
    bool isSuccess = false;

    _updateProfileInProgress = true;
    notifyListeners();

    Map<String, dynamic> requestBody = {
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "mobile": mobile,
    };

    if (password.isNotEmpty) {
      requestBody["password"] = password;
    }

    String? encodedPhoto;

    if (selectedImage != null) {
      List<int> bytes = await selectedImage.readAsBytes();
      encodedPhoto = jsonEncode(bytes);
      requestBody["photo"] = encodedPhoto;
    }
    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.updateProfileUrl,
      body: requestBody,
    );

    if (response.isSuccess) {
      UserModel model = UserModel(
        id: AuthController.userModel!.id,
        email: email,
        firstName: firstName,
        lastName: lastName,
        mobile: mobile,
        photo: encodedPhoto ?? AuthController.userModel!.photo,
      );
      await AuthController.updateUserData(model);
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _updateProfileInProgress = false;
    notifyListeners();

    return isSuccess;
  }
}
