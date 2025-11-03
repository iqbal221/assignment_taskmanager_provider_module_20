import 'dart:convert';

import 'package:assignment_taskmanager_module_20/data/controllers/auth_controller.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/login_screen.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/update_profile_screen.dart';
import 'package:flutter/material.dart';

class TMAppBar extends StatefulWidget implements PreferredSizeWidget {
  const TMAppBar({super.key, required this.fromUpdateProfile});

  final bool? fromUpdateProfile;

  static const String name = "/login";

  @override
  State<TMAppBar> createState() => _TMAppBarState();

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class _TMAppBarState extends State<TMAppBar> {
  @override
  Widget build(BuildContext context) {
    final profilePhoto = AuthController.userModel!.photo;
    return AppBar(
      backgroundColor: Colors.blue,
      title: GestureDetector(
        onTap: () {
          if (widget.fromUpdateProfile ?? false) {
            return;
          }
          Navigator.pushNamed(context, UpdateProfileScreen.name);
        },
        child: Row(
          spacing: 10,
          children: [
            CircleAvatar(
              child: profilePhoto.isNotEmpty
                  ? Image.memory(jsonDecode(profilePhoto))
                  : Icon(Icons.person),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AuthController.userModel?.fullName ?? "",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(color: Colors.black),
                ),
                Text(
                  AuthController.userModel?.email ?? "",
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.black),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        IconButton(onPressed: _signOut, icon: Icon(Icons.logout_outlined)),
      ],
    );
  }

  Future<void> _signOut() async {
    await AuthController.clearUserData();
    Navigator.pushNamedAndRemoveUntil(
      context,
      LoginScreen.name,
      (predicate) => false,
    );
  }
}
