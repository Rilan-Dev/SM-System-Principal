// widgets/common/bottom_navigation.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppBottomNavigation extends StatefulWidget {
  final int selectedIndex;

  const AppBottomNavigation({
    super.key,
    required this.selectedIndex,
  });

  @override
  State<AppBottomNavigation> createState() => _AppBottomNavigationState();
}

class _AppBottomNavigationState extends State<AppBottomNavigation> {
  late int _selectedIndex;

  final List<String> _routes = [
    '/dashboard',     // index 0
    '/studentsList',  // index 1
    '/teachersList',  // index 2 (you’ll need to add route in AppRouter)
    // '/attendance',    // index 3
    // '/reports',       // index 4 (you’ll need to add route in AppRouter)
    // '/profile',       // index 5 (you’ll need to add route in AppRouter)
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Use GoRouter for navigation
    context.go(_routes[index]);
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people),
          label: 'Students',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.school),
          label: 'Teachers',
        ),
        // BottomNavigationBarItem(
        //   icon: Icon(Icons.assignment_turned_in),
        //   label: 'Attendance',
        // ),
        // BottomNavigationBarItem(
        //   icon: Icon(Icons.bar_chart),
        //   label: 'Reports',
        // ),
        // BottomNavigationBarItem(
        //   icon: Icon(Icons.person),
        //   label: 'Profile',
        // ),
      ],
      currentIndex: _selectedIndex,
      selectedItemColor: Theme.of(context).primaryColor,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      onTap: _onItemTapped,
    );
  }
}
