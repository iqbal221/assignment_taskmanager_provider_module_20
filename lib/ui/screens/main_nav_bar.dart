import 'package:assignment_taskmanager_module_20/ui/screens/cancelled_task_screen.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/completed_task_screen.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/dashboard_screen.dart';
import 'package:assignment_taskmanager_module_20/ui/screens/progress_task_screen.dart';
import 'package:assignment_taskmanager_module_20/ui/widgets/app_bar.dart';
import 'package:flutter/material.dart';

class MainNavBar extends StatefulWidget {
  const MainNavBar({super.key});

  static const String name = "/main-nav-bar";

  @override
  State<MainNavBar> createState() => _MainNavBarState();
}

class _MainNavBarState extends State<MainNavBar> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    DashboardScreen(),
    ProgressTaskScreen(),
    CancelledTaskScreen(),
    CompletedTaskScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(fromUpdateProfile: false),
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          _selectedIndex = index;
          setState(() {});
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.new_label_outlined),
            label: "New",
          ),
          NavigationDestination(
            icon: Icon(Icons.refresh_outlined),
            label: "Progress",
          ),
          NavigationDestination(
            icon: Icon(Icons.cancel_outlined),
            label: "Cancell",
          ),
          NavigationDestination(icon: Icon(Icons.done), label: "Completed"),
        ],
      ),
    );
  }
}
