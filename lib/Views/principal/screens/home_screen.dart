// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import '../../../state/providers.dart';
// import '../../../widgets/loading_indicator.dart';
//
// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final authState = ref.watch(authStateProvider);
//     final attendanceSummary = ref.watch(attendanceSummaryProvider);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('EduSync Dashboard'),
//         actions: [
//           PopupMenuButton<String>(
//             onSelected: (value) {
//               if (value == 'logout') {
//                 _showLogoutDialog(context, ref);
//               }
//             },
//             itemBuilder: (context) => [
//               PopupMenuItem(
//                 value: 'profile',
//                 child: Row(
//                   children: [
//                     const Icon(Icons.person),
//                     const SizedBox(width: 8),
//                     Text(authState.user?.fullName ?? 'Profile'),
//                   ],
//                 ),
//               ),
//               const PopupMenuItem(
//                 value: 'logout',
//                 child: Row(
//                   children: [
//                     Icon(Icons.logout),
//                     SizedBox(width: 8),
//                     Text('Logout'),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Welcome Card
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Row(
//                   children: [
//                     CircleAvatar(
//                       radius: 30,
//                       backgroundColor: Theme.of(context).colorScheme.primary,
//                       child: Text(
//                         (authState.user?.firstName.isNotEmpty == true)
//                             ? authState.user!.firstName[0].toUpperCase()
//                             : 'P', // fallback letter if firstName is null or empty
//                         style: const TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 16),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Welcome back,',
//                             style: Theme.of(context).textTheme.bodyMedium,
//                           ),
//                           Text(
//                             authState.user?.fullName ?? 'Principal',
//                             style: Theme.of(context).textTheme.headlineMedium,
//                           ),
//                           Text(
//                             authState.user?.email ?? '',
//                             style: Theme.of(context).textTheme.bodySmall,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 24),
//
//             // Quick Actions
//             Text(
//               'Quick Actions',
//               style: Theme.of(context).textTheme.headlineSmall,
//             ),
//             const SizedBox(height: 16),
//
//             GridView.count(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               crossAxisCount: 2,
//               crossAxisSpacing: 16,
//               mainAxisSpacing: 16,
//               children: [
//                 _buildActionCard(
//                   context,
//                   title: 'Attendance',
//                   subtitle: 'View student & teacher attendance',
//                   icon: Icons.how_to_reg,
//                   color: Theme.of(context).colorScheme.primary,
//                   onTap: () => context.go('/attendance'),
//                 ),
//                 _buildActionCard(
//                   context,
//                   title: 'Messages',
//                   subtitle: 'Send messages to teachers',
//                   icon: Icons.message,
//                   color: Theme.of(context).colorScheme.secondary,
//                   onTap: () => context.go('/messaging'),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 24),
//
//             // Attendance Overview
//             Text(
//               'Today\'s Attendance Overview',
//               style: Theme.of(context).textTheme.headlineSmall,
//             ),
//             const SizedBox(height: 16),
//
//             attendanceSummary.when(
//               data: (summaries) {
//                 if (summaries.isEmpty) {
//                   return Card(
//                     child: Padding(
//                       padding: const EdgeInsets.all(24.0),
//                       child: Column(
//                         children: [
//                           Icon(
//                             Icons.info_outline,
//                             size: 48,
//                             color: Theme.of(context).colorScheme.onSurfaceVariant,
//                           ),
//                           const SizedBox(height: 16),
//                           Text(
//                             'No attendance data available',
//                             style: Theme.of(context).textTheme.titleMedium,
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }
//
//                 return Column(
//                   children: summaries.map((summary) => Card(
//                     child: ListTile(
//                       leading: CircleAvatar(
//                         backgroundColor: _getAttendanceColor(summary.attendancePercentage),
//                         child: Text(
//                           '${summary.attendancePercentage.toInt()}%',
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 12,
//                           ),
//                         ),
//                       ),
//                       title: Text('${summary.className} - ${summary.sectionName}'),
//                       subtitle: Text(
//                         '${summary.presentCount}/${summary.totalStudents} present',
//                       ),
//                       trailing: Text(
//                         summary.date,
//                         style: Theme.of(context).textTheme.bodySmall,
//                       ),
//                     ),
//                   )).toList(),
//                 );
//               },
//               loading: () => const LoadingIndicator(),
//               error: (error, stack) => Card(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     children: [
//                       Icon(
//                         Icons.error_outline,
//                         size: 48,
//                         color: Theme.of(context).colorScheme.error,
//                       ),
//                       const SizedBox(height: 16),
//                       Text(
//                         'Failed to load attendance data',
//                         style: Theme.of(context).textTheme.titleMedium,
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         error.toString(),
//                         style: Theme.of(context).textTheme.bodySmall,
//                         textAlign: TextAlign.center,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildActionCard(
//     BuildContext context, {
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return Card(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(12),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 icon,
//                 size: 48,
//                 color: color,
//               ),
//               const SizedBox(height: 12),
//               Text(
//                 title,
//                 style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                   fontWeight: FontWeight.bold,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 subtitle,
//                 style: Theme.of(context).textTheme.bodySmall,
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Color _getAttendanceColor(double percentage) {
//     if (percentage >= 90) return Colors.green;
//     if (percentage >= 75) return Colors.orange;
//     return Colors.red;
//   }
//
//   void _showLogoutDialog(BuildContext context, WidgetRef ref) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Logout'),
//         content: const Text('Are you sure you want to logout?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context).pop(),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               ref.read(authStateProvider.notifier).logout();
//             },
//             child: const Text('Logout'),
//           ),
//         ],
//       ),
//     );
//   }
// }
