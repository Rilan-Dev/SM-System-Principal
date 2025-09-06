// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:principal_edusync/models/attendance_models.dart';
// import '../../../state/providers.dart';
// import '../../../widgets/loading_indicator.dart';
//
// class AttendanceScreen extends ConsumerStatefulWidget {
//   const AttendanceScreen({super.key});
//
//   @override
//   ConsumerState<AttendanceScreen> createState() => _AttendanceScreenState();
// }
//
// class _AttendanceScreenState extends ConsumerState<AttendanceScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Attendance'),
//         bottom: TabBar(
//           controller: _tabController,
//           tabs: const [
//             Tab(text: 'Students', icon: Icon(Icons.school)),
//             Tab(text: 'Teachers', icon: Icon(Icons.person)),
//           ],
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: const [
//           StudentAttendanceTab(),
//           TeacherAttendanceTab(),
//         ],
//       ),
//     );
//   }
// }
//
// class StudentAttendanceTab extends ConsumerWidget {
//   const StudentAttendanceTab({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final attendanceSummary = ref.watch(attendanceSummaryProvider);
//
//     return RefreshIndicator(
//       onRefresh: () => ref.refresh(attendanceSummaryProvider.future),
//       child: attendanceSummary.when(
//         data: (summaries) {
//           if (summaries.isEmpty) {
//             return const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.info_outline, size: 64, color: Colors.grey),
//                   SizedBox(height: 16),
//                   Text('No attendance data available'),
//                 ],
//               ),
//             );
//           }
//
//           return ListView.builder(
//             padding: const EdgeInsets.all(16.0),
//             itemCount: summaries.length,
//             itemBuilder: (context, index) {
//               final summary = summaries[index];
//               return _buildAttendanceSummaryCard(context, summary);
//             },
//           );
//         },
//         loading: () => const LoadingIndicator(),
//         error: (error, stack) => Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 Icons.error_outline,
//                 size: 64,
//                 color: Theme.of(context).colorScheme.error,
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 'Failed to load attendance data',
//                 style: Theme.of(context).textTheme.titleMedium,
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 error.toString(),
//                 style: Theme.of(context).textTheme.bodySmall,
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () => ref.refresh(attendanceSummaryProvider.future),
//                 child: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildAttendanceSummaryCard(BuildContext context, AttendanceSummary summary) {
//     final percentage = summary.attendancePercentage;
//     final color = _getAttendanceColor(percentage);
//
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: InkWell(
//         onTap: () => _showAttendanceDetails(context, summary),
//         borderRadius: BorderRadius.circular(12),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           '${summary.className} - ${summary.sectionName}',
//                           style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           summary.date,
//                           style: Theme.of(context).textTheme.bodySmall,
//                         ),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                     decoration: BoxDecoration(
//                       color: color.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(color: color),
//                     ),
//                     child: Text(
//                       '${percentage.toInt()}%',
//                       style: TextStyle(
//                         color: color,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   _buildStatChip(
//                     context,
//                     'Present',
//                     summary.presentCount.toString(),
//                     Colors.green,
//                   ),
//                   const SizedBox(width: 8),
//                   _buildStatChip(
//                     context,
//                     'Absent',
//                     summary.absentCount.toString(),
//                     Colors.red,
//                   ),
//                   const SizedBox(width: 8),
//                   _buildStatChip(
//                     context,
//                     'Total',
//                     summary.totalStudents.toString(),
//                     Colors.blue,
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               LinearProgressIndicator(
//                 value: percentage / 100,
//                 backgroundColor: color.withOpacity(0.2),
//                 valueColor: AlwaysStoppedAnimation<Color>(color),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStatChip(BuildContext context, String label, String value, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             label,
//             style: Theme.of(context).textTheme.bodySmall?.copyWith(
//               color: color,
//             ),
//           ),
//           const SizedBox(width: 4),
//           Text(
//             value,
//             style: Theme.of(context).textTheme.bodySmall?.copyWith(
//               color: color,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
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
//   void _showAttendanceDetails(BuildContext context, AttendanceSummary summary) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (context) => DraggableScrollableSheet(
//         initialChildSize: 0.7,
//         maxChildSize: 0.9,
//         minChildSize: 0.5,
//         builder: (context, scrollController) => Container(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: Container(
//                   width: 40,
//                   height: 4,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[300],
//                     borderRadius: BorderRadius.circular(2),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 'Attendance Details',
//                 style: Theme.of(context).textTheme.headlineSmall,
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 '${summary.className} - ${summary.sectionName} (${summary.date})',
//                 style: Theme.of(context).textTheme.titleMedium,
//               ),
//               const SizedBox(height: 16),
//               Expanded(
//                 child: AbsentStudentsList(
//                   className: summary.className,
//                   sectionName: summary.sectionName,
//                   scrollController: scrollController,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class AbsentStudentsList extends ConsumerWidget {
//   final String? className;
//   final String? sectionName;
//   final ScrollController scrollController;
//
//   const AbsentStudentsList({
//     super.key,
//     this.className,
//     this.sectionName,
//     required this.scrollController,
//   });
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final absentStudentsProvider = FutureProvider.autoDispose<List<AttendanceRecord>>((ref) async {
//       final service = ref.read(principalServiceProvider);
//       final response = await service.getStudentsByFilter(
//         className: className,
//         section: sectionName,
//       );
//       return response.results.where((record) => !record.isPresent).toList();
//     });
//
//     final absentStudents = ref.watch(absentStudentsProvider);
//
//     return absentStudents.when(
//       data: (students) {
//         if (students.isEmpty) {
//           return const Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.check_circle, size: 64, color: Colors.green),
//                 SizedBox(height: 16),
//                 Text('All students are present!'),
//               ],
//             ),
//           );
//         }
//
//         return ListView.builder(
//           controller: scrollController,
//           itemCount: students.length,
//           itemBuilder: (context, index) {
//             final student = students[index];
//             return ListTile(
//               leading: CircleAvatar(
//                 backgroundColor: Colors.red.withOpacity(0.1),
//                 child: const Icon(Icons.person, color: Colors.red),
//               ),
//               title: Text(student.studentName ?? 'Unknown Student'),
//               subtitle: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text('${student.studentClass} - ${student.studentSection}'),
//                   if (student.remarks != null && student.remarks!.isNotEmpty)
//                     Text(
//                       student.remarks!,
//                       style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                         fontStyle: FontStyle.italic,
//                       ),
//                     ),
//                 ],
//               ),
//               trailing: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: Colors.red.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Text(
//                   'Absent',
//                   style: TextStyle(
//                     color: Colors.red,
//                     fontSize: 12,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//       loading: () => const LoadingIndicator(),
//       error: (error, stack) => Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.error_outline,
//               size: 48,
//               color: Theme.of(context).colorScheme.error,
//             ),
//             const SizedBox(height: 16),
//             Text('Failed to load absent students'),
//             const SizedBox(height: 8),
//             ElevatedButton(
//               onPressed: () => ref.refresh(absentStudentsProvider.future),
//               child: const Text('Retry'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class TeacherAttendanceTab extends ConsumerWidget {
//   const TeacherAttendanceTab({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final teachers = ref.watch(teachersProvider);
//
//     return RefreshIndicator(
//       onRefresh: () => ref.refresh(teachersProvider.future),
//       child: teachers.when(
//         data: (teacherList) {
//           if (teacherList.isEmpty) {
//             return const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.info_outline, size: 64, color: Colors.grey),
//                   SizedBox(height: 16),
//                   Text('No teacher data available'),
//                 ],
//               ),
//             );
//           }
//
//           return ListView.builder(
//             padding: const EdgeInsets.all(16.0),
//             itemCount: teacherList.length,
//             itemBuilder: (context, index) {
//               final teacher = teacherList[index];
//               return _buildTeacherCard(context, teacher);
//             },
//           );
//         },
//         loading: () => const LoadingIndicator(),
//         error: (error, stack) => Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 Icons.error_outline,
//                 size: 64,
//                 color: Theme.of(context).colorScheme.error,
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 'Failed to load teacher data',
//                 style: Theme.of(context).textTheme.titleMedium,
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () => ref.refresh(teachersProvider.future),
//                 child: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTeacherCard(BuildContext context, Teacher teacher) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: teacher.isActive
//               ? Colors.green.withOpacity(0.1)
//               : Colors.grey.withOpacity(0.1),
//           child: Icon(
//             Icons.person,
//             color: teacher.isActive ? Colors.green : Colors.grey,
//           ),
//         ),
//         title: Text(
//           teacher.fullName,
//           style: Theme.of(context).textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (teacher.subject != null)
//               Text('Subject: ${teacher.subject}'),
//             if (teacher.employeeId != null)
//               Text('ID: ${teacher.employeeId}'),
//             if (teacher.phone != null)
//               Text('Phone: ${teacher.phone}'),
//           ],
//         ),
//         trailing: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//           decoration: BoxDecoration(
//             color: teacher.isActive
//                 ? Colors.green.withOpacity(0.1)
//                 : Colors.grey.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Text(
//             teacher.isActive ? 'Active' : 'Inactive',
//             style: TextStyle(
//               color: teacher.isActive ? Colors.green : Colors.grey,
//               fontSize: 12,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         isThreeLine: true,
//       ),
//     );
//   }
// }
