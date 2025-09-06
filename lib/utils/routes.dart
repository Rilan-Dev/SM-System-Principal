import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:principal_edusync/Views/Home/dashboard_screen.dart';
import 'package:principal_edusync/Views/Home/widgets/bottom_navigation.dart';
import 'package:principal_edusync/Views/student/screens/student_list_screen.dart';
import 'package:principal_edusync/Views/teacher/screens/assignment_list_screen.dart';
import 'package:principal_edusync/Views/teacher/screens/attendance_screen.dart';
import 'package:principal_edusync/Views/auth/screens/login_screen.dart';
import 'package:principal_edusync/Views/teacher/screens/teacher_list.screen.dart';
import 'package:principal_edusync/providers/auth_provider.dart';

class AppRouter {
  static GoRouter router(AuthProvider authProvider) {
    return GoRouter(
      initialLocation: '/login',
      redirect: (context, state) {
        final isLoggedIn = authProvider.isLoggedIn;
        final isLoading = authProvider.isLoading;
        final userRole = authProvider.userRole;

        if (isLoading) return null;
        if (!isLoggedIn) return '/login';

        if (state.matchedLocation == '/login') {
          if (userRole == 'principal') {
            return '/dashboard';
          }
        }
        return null;
      },
      routes: [
        GoRoute(
          path: '/login',
          name: 'login',
          builder: (context, state) => const LoginScreen(),
        ),

        /// ShellRoute keeps bottom nav visible only for main tabs
        ShellRoute(
          builder: (context, state, child) {
            final index = _getIndexForLocation(state.matchedLocation);
            return Scaffold(
              body: child,
              bottomNavigationBar: AppBottomNavigation(selectedIndex: index),
            );
          },
          routes: [
            GoRoute(
              path: '/dashboard',
              name: 'dashboard',
              builder: (context, state) => const DashboardScreen(),
            ),
            GoRoute(
              path: '/studentsList',
              name: 'studentsList',
              builder: (context, state) => const StudentsListScreen(),
            ),
            GoRoute(
              path: '/teachersList',
              name: 'teachersList',
              builder: (context, state) => const TeachersListScreen(),
            ),
            // GoRoute(
            //   path: '/attendance',
            //   name: 'attendance',
            //   builder: (context, state) => const ClassMappingScreen(),
            // ),
          ],
        ),

        /// Other routes (open without bottom nav)
        GoRoute(
          path: '/reports',
          name: 'reports',
          builder: (context, state) => const Placeholder(), // TODO: ReportsScreen
        ),
        GoRoute(
          path: '/profile',
          name: 'profile',
          builder: (context, state) => const Placeholder(), // TODO: ProfileScreen
        ),
        GoRoute(
          path: '/teachers',
          name: 'teachers',
          builder: (context, state) => const Placeholder(), // TODO: TeachersScreen
        ),
      ],
    );
  }

  /// Helper to sync selected tab with BottomNavigationBar
  static int _getIndexForLocation(String location) {
    switch (location) {
      case '/dashboard':
        return 0;
      case '/studentsList':
        return 1;
      case '/teachers':
        return 2; // outside shell, so won't show bottom nav
      case '/attendance':
        return 3;
      case '/reports':
        return 4; // outside shell, so won't show bottom nav
      case '/profile':
        return 5; // outside shell, so won't show bottom nav
      default:
        return 0;
    }
  }
}
