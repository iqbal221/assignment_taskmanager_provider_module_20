import 'package:assignment_taskmanager_module_20/data/controllers/add_new_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/auth_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/cancelled_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/completed_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/delete_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/login_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/new_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/progress_task_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/update_profile_controller.dart';
import 'package:assignment_taskmanager_module_20/data/controllers/update_task_controller.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/dashboard_screen.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/login_screen.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/main_nav_bar.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/signup_screen.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/splash_screen.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/update_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TaskManager extends StatelessWidget {
  const TaskManager({super.key});

  static GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CancelledTaskController()),
        ChangeNotifierProvider(create: (_) => CompletedTaskController()),
        ChangeNotifierProvider(create: (_) => DeleteTaskController()),
        ChangeNotifierProvider(create: (_) => LoginController()),
        ChangeNotifierProvider(create: (_) => NewTaskController()),
        ChangeNotifierProvider(create: (_) => ProgressTaskController()),
        ChangeNotifierProvider(create: (_) => UpdateProfileController()),
        ChangeNotifierProvider(create: (_) => UpdateTaskController()),
        ChangeNotifierProvider(create: (_) => AddNewTaskController()),
      ],

      child: MaterialApp(
        navigatorKey: navigator,
        theme: ThemeData(
          textTheme: TextTheme(
            titleLarge: TextStyle(
              fontSize: 28,
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            fillColor: Colors.white,
            filled: true,
            hintStyle: TextStyle(color: Colors.grey),
            contentPadding: EdgeInsets.symmetric(horizontal: 16),
            border: OutlineInputBorder(borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
            errorBorder: OutlineInputBorder(borderSide: BorderSide.none),
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.blue,
              fixedSize: Size.fromWidth(double.maxFinite),
              padding: EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        initialRoute: SplashScreen.name,
        routes: {
          SplashScreen.name: (_) => SplashScreen(),
          LoginScreen.name: (_) => LoginScreen(),
          SignupScreen.name: (_) => SignupScreen(),
          DashboardScreen.name: (_) => DashboardScreen(),
          MainNavBar.name: (_) => MainNavBar(),
          UpdateProfileScreen.name: (_) => UpdateProfileScreen(),
        },
      ),
    );
  }
}
