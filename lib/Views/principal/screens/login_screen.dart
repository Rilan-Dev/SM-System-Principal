// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../state/providers.dart';
//
// class LoginScreen extends ConsumerStatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   ConsumerState<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends ConsumerState<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _usernameController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _obscurePassword = true;
//
//   @override
//   void dispose() {
//     _usernameController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final authState = ref.watch(authStateProvider);
//
//     ref.listen<AuthState>(authStateProvider, (previous, next) {
//       if (next.error != null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(next.error!),
//             backgroundColor: Theme.of(context).colorScheme.error,
//           ),
//         );
//       }
//     });
//
//     return Scaffold(
//       backgroundColor: Theme.of(context).colorScheme.surface,
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(24.0),
//             child: Card(
//               elevation: 8,
//               child: Padding(
//                 padding: const EdgeInsets.all(32.0),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       // Logo and Title
//                       Icon(
//                         Icons.school,
//                         size: 64,
//                         color: Theme.of(context).colorScheme.primary,
//                       ),
//                       const SizedBox(height: 16),
//                       Text(
//                         'EduSync',
//                         style: Theme.of(context).textTheme.displayLarge?.copyWith(
//                           color: Theme.of(context).colorScheme.primary,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         'Principal Portal',
//                         style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                           color: Theme.of(context).colorScheme.onSurfaceVariant,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 32),
//
//                       // Username Field
//                       TextFormField(
//                         controller: _usernameController,
//                         decoration: const InputDecoration(
//                           labelText: 'Username',
//                           prefixIcon: Icon(Icons.person),
//                         ),
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Please enter your username';
//                           }
//                           return null;
//                         },
//                         enabled: !authState.isLoading,
//                       ),
//                       const SizedBox(height: 16),
//
//                       // Password Field
//                       TextFormField(
//                         controller: _passwordController,
//                         obscureText: _obscurePassword,
//                         decoration: InputDecoration(
//                           labelText: 'Password',
//                           prefixIcon: const Icon(Icons.lock),
//                           suffixIcon: IconButton(
//                             icon: Icon(
//                               _obscurePassword ? Icons.visibility : Icons.visibility_off,
//                             ),
//                             onPressed: () {
//                               setState(() {
//                                 _obscurePassword = !_obscurePassword;
//                               });
//                             },
//                           ),
//                         ),
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Please enter your password';
//                           }
//                           return null;
//                         },
//                         enabled: !authState.isLoading,
//                       ),
//                       const SizedBox(height: 24),
//
//                       // Login Button
//                       ElevatedButton(
//                         onPressed: authState.isLoading ? null : _handleLogin,
//                         child: authState.isLoading
//                             ? const SizedBox(
//                                 height: 20,
//                                 width: 20,
//                                 child: CircularProgressIndicator(strokeWidth: 2),
//                               )
//                             : const Text('Login'),
//                       ),
//
//                       const SizedBox(height: 16),
//
//                       // Demo credentials hint
//                       // Container(
//                       //   padding: const EdgeInsets.all(12),
//                       //   decoration: BoxDecoration(
//                       //     color: Theme.of(context).colorScheme.surfaceVariant,
//                       //     borderRadius: BorderRadius.circular(8),
//                       //   ),
//                       //   child: Column(
//                       //     crossAxisAlignment: CrossAxisAlignment.start,
//                       //     children: [
//                       //       Text(
//                       //         'Demo Credentials:',
//                       //         style: Theme.of(context).textTheme.labelLarge,
//                       //       ),
//                       //       const SizedBox(height: 4),
//                       //       Text(
//                       //         'Username: principal\nPassword: password',
//                       //         style: Theme.of(context).textTheme.bodySmall,
//                       //       ),
//                       //     ],
//                       //   ),
//                       // ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _handleLogin() {
//     if (_formKey.currentState!.validate()) {
//       ref.read(authStateProvider.notifier).login(
//         _usernameController.text.trim(),
//         _passwordController.text,
//       );
//     }
//   }
// }
