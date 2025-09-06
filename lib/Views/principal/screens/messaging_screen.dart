// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:principal_edusync/models/attendance_models.dart';
// import 'package:principal_edusync/models/message.dart';
// import '../../../state/providers.dart';
// import '../../../widgets/loading_indicator.dart';
//
// class MessagingScreen extends ConsumerStatefulWidget {
//   const MessagingScreen({super.key});
//
//   @override
//   ConsumerState<MessagingScreen> createState() => _MessagingScreenState();
// }
//
// class _MessagingScreenState extends ConsumerState<MessagingScreen>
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
//         title: const Text('Messages'),
//         bottom: TabBar(
//           controller: _tabController,
//           tabs: const [
//             Tab(text: 'Inbox', icon: Icon(Icons.inbox)),
//             Tab(text: 'Compose', icon: Icon(Icons.edit)),
//           ],
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: const [
//           MessagesInboxTab(),
//           ComposeMessageTab(),
//         ],
//       ),
//     );
//   }
// }
//
// class MessagesInboxTab extends ConsumerWidget {
//   const MessagesInboxTab({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final messages = ref.watch(messagesProvider);
//
//     return RefreshIndicator(
//       onRefresh: () => ref.refresh(messagesProvider.future),
//       child: messages.when(
//         data: (messageList) {
//           if (messageList.isEmpty) {
//             return const Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.inbox, size: 64, color: Colors.grey),
//                   SizedBox(height: 16),
//                   Text('No messages found'),
//                 ],
//               ),
//             );
//           }
//
//           return ListView.builder(
//             padding: const EdgeInsets.all(16.0),
//             itemCount: messageList.length,
//             itemBuilder: (context, index) {
//               final message = messageList[index];
//               return _buildMessageCard(context, message);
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
//                 'Failed to load messages',
//                 style: Theme.of(context).textTheme.titleMedium,
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () => ref.refresh(messagesProvider.future),
//                 child: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildMessageCard(BuildContext context, Message message) {
//     final isUnread = !message.isRead;
//     final priorityColor = _getPriorityColor(message.priority);
//
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: InkWell(
//         onTap: () => _showMessageDetails(context, message),
//         borderRadius: BorderRadius.circular(12),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   if (isUnread)
//                     Container(
//                       width: 8,
//                       height: 8,
//                       decoration: const BoxDecoration(
//                         color: Colors.blue,
//                         shape: BoxShape.circle,
//                       ),
//                     ),
//                   if (isUnread) const SizedBox(width: 8),
//                   Expanded(
//                     child: Text(
//                       message.subject,
//                       style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                         fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
//                       ),
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                     decoration: BoxDecoration(
//                       color: priorityColor.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Text(
//                       message.priority.toUpperCase(),
//                       style: TextStyle(
//                         color: priorityColor,
//                         fontSize: 10,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 message.senderDetails?.fullName ?? 'Unknown Sender',
//                 style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 message.content,
//                 style: Theme.of(context).textTheme.bodyMedium,
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(height: 8),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     _formatDateTime(message.createdAt.toString()),
//                     style: Theme.of(context).textTheme.bodySmall,
//                   ),
//                   if (message.recipientType.length > 1)
//                     Text(
//                       '${message.recipientType.length} recipients',
//                       style: Theme.of(context).textTheme.bodySmall,
//                     ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Color _getPriorityColor(String priority) {
//     switch (priority.toLowerCase()) {
//       case 'high':
//         return Colors.red;
//       case 'medium':
//         return Colors.orange;
//       case 'low':
//         return Colors.green;
//       default:
//         return Colors.blue;
//     }
//   }
//
//   String _formatDateTime(String dateTimeStr) {
//     try {
//       final dateTime = DateTime.parse(dateTimeStr);
//       final now = DateTime.now();
//       final difference = now.difference(dateTime);
//
//       if (difference.inDays > 0) {
//         return '${difference.inDays}d ago';
//       } else if (difference.inHours > 0) {
//         return '${difference.inHours}h ago';
//       } else if (difference.inMinutes > 0) {
//         return '${difference.inMinutes}m ago';
//       } else {
//         return 'Just now';
//       }
//     } catch (e) {
//       return dateTimeStr;
//     }
//   }
//
//   void _showMessageDetails(BuildContext context, Message message) {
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
//                 message.subject,
//                 style: Theme.of(context).textTheme.headlineSmall,
//               ),
//               const SizedBox(height: 8),
//               Row(
//                 children: [
//                   Text(
//                     'From: ${message.senderDetails?.fullName ?? 'Unknown'}',
//                     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const Spacer(),
//                   Text(
//                     _formatDateTime(message.createdAt.toString()),
//                     style: Theme.of(context).textTheme.bodySmall,
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Expanded(
//                 child: SingleChildScrollView(
//                   controller: scrollController,
//                   child: Text(
//                     message.content,
//                     style: Theme.of(context).textTheme.bodyMedium,
//                   ),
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
// class ComposeMessageTab extends ConsumerStatefulWidget {
//   const ComposeMessageTab({super.key});
//
//   @override
//   ConsumerState<ComposeMessageTab> createState() => _ComposeMessageTabState();
// }
//
// class _ComposeMessageTabState extends ConsumerState<ComposeMessageTab> {
//   final _formKey = GlobalKey<FormState>();
//   final _subjectController = TextEditingController();
//   final _contentController = TextEditingController();
//
//   String _selectedRecipientType = 'all_teachers';
//   final List<Teacher> _selectedTeachers = [];
//   String _selectedPriority = 'normal';
//   bool _isSending = false;
//
//   @override
//   void dispose() {
//     _subjectController.dispose();
//     _contentController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final teachers = ref.watch(teachersProvider);
//
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Form(
//         key: _formKey,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Recipient Selection
//             Text(
//               'Recipients',
//               style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 8),
//
//             DropdownButtonFormField<String>(
//               value: _selectedRecipientType,
//               decoration: const InputDecoration(
//                 labelText: 'Send to',
//                 prefixIcon: Icon(Icons.group),
//               ),
//               items: const [
//                 DropdownMenuItem(
//                   value: 'all_teachers',
//                   child: Text('All Teachers'),
//                 ),
//                 DropdownMenuItem(
//                   value: 'specific',
//                   child: Text('Specific Teachers'),
//                 ),
//               ],
//               onChanged: (value) {
//                 setState(() {
//                   _selectedRecipientType = value!;
//                   _selectedTeachers.clear();
//                 });
//               },
//             ),
//
//             if (_selectedRecipientType == 'specific') ...[
//               const SizedBox(height: 16),
//               teachers.when(
//                 data: (teacherList) => _buildTeacherSelection(teacherList),
//                 loading: () => const LoadingIndicator(),
//                 error: (error, stack) => Text('Error loading teachers: $error'),
//               ),
//             ],
//
//             const SizedBox(height: 16),
//
//             // Priority Selection
//             DropdownButtonFormField<String>(
//               value: _selectedPriority,
//               decoration: const InputDecoration(
//                 labelText: 'Priority',
//                 prefixIcon: Icon(Icons.priority_high),
//               ),
//               items: const [
//                 DropdownMenuItem(value: 'low', child: Text('Low')),
//                 DropdownMenuItem(value: 'normal', child: Text('Normal')),
//                 DropdownMenuItem(value: 'medium', child: Text('Medium')),
//                 DropdownMenuItem(value: 'high', child: Text('High')),
//               ],
//               onChanged: (value) {
//                 setState(() {
//                   _selectedPriority = value!;
//                 });
//               },
//             ),
//
//             const SizedBox(height: 16),
//
//             // Subject Field
//             TextFormField(
//               controller: _subjectController,
//               decoration: const InputDecoration(
//                 labelText: 'Subject',
//                 prefixIcon: Icon(Icons.subject),
//               ),
//               validator: (value) {
//                 if (value == null || value.trim().isEmpty) {
//                   return 'Please enter a subject';
//                 }
//                 return null;
//               },
//             ),
//
//             const SizedBox(height: 16),
//
//             // Content Field
//             Expanded(
//               child: TextFormField(
//                 controller: _contentController,
//                 decoration: const InputDecoration(
//                   labelText: 'Message Content',
//                   prefixIcon: Icon(Icons.message),
//                   alignLabelWithHint: true,
//                 ),
//                 maxLines: null,
//                 expands: true,
//                 textAlignVertical: TextAlignVertical.top,
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return 'Please enter message content';
//                   }
//                   return null;
//                 },
//               ),
//             ),
//
//             const SizedBox(height: 16),
//
//             // Send Button
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _isSending ? null : _sendMessage,
//                 child: _isSending
//                     ? const SizedBox(
//                         height: 20,
//                         width: 20,
//                         child: CircularProgressIndicator(strokeWidth: 2),
//                       )
//                     : const Text('Send Message'),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTeacherSelection(List<Teacher> teachers) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Select Teachers (${_selectedTeachers.length} selected)',
//           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Container(
//           height: 200,
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey.shade300),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: ListView.builder(
//             itemCount: teachers.length,
//             itemBuilder: (context, index) {
//               final teacher = teachers[index];
//               final isSelected = _selectedTeachers.contains(teacher);
//
//               return CheckboxListTile(
//                 title: Text(teacher.fullName),
//                 subtitle: Text(teacher.subject ?? 'No subject'),
//                 value: isSelected,
//                 onChanged: (selected) {
//                   setState(() {
//                     if (selected == true) {
//                       _selectedTeachers.add(teacher);
//                     } else {
//                       _selectedTeachers.remove(teacher);
//                     }
//                   });
//                 },
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   Future<void> _sendMessage() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     if (_selectedRecipientType == 'specific' && _selectedTeachers.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please select at least one teacher'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }
//
//     setState(() {
//       _isSending = true;
//     });
//
//     try {
//       final service = ref.read(principalServiceProvider);
//
//       if (_selectedRecipientType == 'all_teachers') {
//         await service.sendBulkMessage(
//           subject: _subjectController.text.trim(),
//           content: _contentController.text.trim(),
//           recipientType: 'all_teachers',
//           priority: _selectedPriority,
//         );
//       } else {
//         await service.sendMessage(
//           subject: _subjectController.text.trim(),
//           content: _contentController.text.trim(),
//           recipients: _selectedTeachers.map((t) => t.userId).toList(),
//           priority: _selectedPriority,
//         );
//       }
//
//       // Clear form
//       _subjectController.clear();
//       _contentController.clear();
//       setState(() {
//         _selectedTeachers.clear();
//         _selectedRecipientType = 'all_teachers';
//         _selectedPriority = 'normal';
//       });
//
//       // Show success message
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Message sent successfully!'),
//             backgroundColor: Colors.green,
//           ),
//         );
//       }
//
//       // Refresh messages
//       ref.refresh(messagesProvider.future);
//
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Failed to send message: $e'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isSending = false;
//         });
//       }
//     }
//   }
// }
