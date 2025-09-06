// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:principal_edusync/models/attendance_models.dart';
// import 'package:principal_edusync/models/auth_models.dart';
// import 'package:principal_edusync/models/message.dart';
// import 'package:principal_edusync/models/user.dart';
// import 'package:principal_edusync/services/auth_service.dart';
// import '../services/principal_service.dart';
// import '../modules/principal/screens/login_screen.dart';
// import '../modules/principal/screens/home_screen.dart';
// import '../modules/principal/screens/attendance_screen.dart';
// import '../modules/principal/screens/messaging_screen.dart';
//
// // Services
// final authServiceProvider = Provider<AuthService>((ref) => AuthService());
// final principalServiceProvider = Provider<PrincipalService>((ref) => PrincipalService());
//
// // Auth state
// final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
//   return AuthNotifier(ref.read(authServiceProvider));
// });
//
// class AuthNotifier extends StateNotifier<AuthState> {
//   final AuthService _authService;
//
//   AuthNotifier(this._authService) : super(const AuthState.initial()) {
//     _checkAuthStatus();
//   }
//
//   Future<void> _checkAuthStatus() async {
//     state = const AuthState.loading();
//
//     final isLoggedIn = await _authService.isLoggedIn();
//     if (isLoggedIn) {
//       final user = await _authService.getCurrentUser();
//       if (user != null) {
//         state = AuthState.authenticated(user);
//         return;
//       }
//     }
//
//     state = const AuthState.unauthenticated();
//   }
//
//   Future<void> login(String username, String password) async {
//     state = const AuthState.loading();
//
//     final result = await _authService.login(username, password);
//     if (result.isSuccess && result.user != null) {
//       state = AuthState.authenticated(result.user!);
//     } else {
//       state = AuthState.error(result.error ?? 'Login failed');
//     }
//   }
//
//   Future<void> logout() async {
//     await _authService.logout();
//     state = const AuthState.unauthenticated();
//   }
// }
//
// class AuthState {
//   final bool isLoading;
//   final bool isAuthenticated;
//   final User? user;
//   final String? error;
//
//   const AuthState._({
//     required this.isLoading,
//     required this.isAuthenticated,
//     this.user,
//     this.error,
//   });
//
//   const AuthState.initial() : this._(isLoading: true, isAuthenticated: false);
//   const AuthState.loading() : this._(isLoading: true, isAuthenticated: false);
//   const AuthState.authenticated(User user) : this._(
//     isLoading: false,
//     isAuthenticated: true,
//     user: user,
//   );
//   const AuthState.unauthenticated() : this._(isLoading: false, isAuthenticated: false);
//   const AuthState.error(String error) : this._(
//     isLoading: false,
//     isAuthenticated: false,
//     error: error,
//   );
// }
//
// // Router
// final routerProvider = Provider<GoRouter>((ref) {
//   final authState = ref.watch(authStateProvider);
//
//   return GoRouter(
//     initialLocation: '/login',
//     redirect: (context, state) {
//       final isLoading = authState.isLoading;
//       final isAuthenticated = authState.isAuthenticated;
//       final isLoginRoute = state.matchedLocation == '/login';
//
//       if (isLoading) return null;
//
//       if (!isAuthenticated && !isLoginRoute) {
//         return '/login';
//       }
//
//       if (isAuthenticated && isLoginRoute) {
//         return '/home';
//       }
//
//       return null;
//     },
//     routes: [
//       GoRoute(
//         path: '/login',
//         builder: (context, state) => const LoginScreen(),
//       ),
//       GoRoute(
//         path: '/home',
//         builder: (context, state) => const HomeScreen(),
//       ),
//       GoRoute(
//         path: '/attendance',
//         builder: (context, state) => const AttendanceScreen(),
//       ),
//       GoRoute(
//         path: '/messaging',
//         builder: (context, state) => const MessagingScreen(),
//       ),
//     ],
//   );
// });
//
// // Principal data providers
// final attendanceSummaryProvider = FutureProvider.autoDispose<List<AttendanceSummary>>((ref) async {
//   final service = ref.read(principalServiceProvider);
//   final response = await service.getAttendanceSummary();
//   return response.results;
// });
//
// final teachersProvider = FutureProvider.autoDispose<List<Teacher>>((ref) async {
//   final service = ref.read(principalServiceProvider);
//   final response = await service.getAllTeachers();
//   return response.results;
// });
//
// final messagesProvider = FutureProvider.autoDispose<List<Message>>((ref) async {
//   final service = ref.read(principalServiceProvider);
//   final response = await service.getMessages();
//   return response.results;
// });
