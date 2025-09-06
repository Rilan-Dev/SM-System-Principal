// views/students/students_list_screen.dart
import 'package:flutter/material.dart';
import 'package:principal_edusync/Views/Home/widgets/error_widget.dart';
import 'package:principal_edusync/Views/Home/widgets/search_bar.dart';
import 'package:principal_edusync/Views/student/widgets/student_list_item.dart';
import 'package:principal_edusync/providers/student_provider.dart';
import 'package:principal_edusync/widgets/loading_indicator.dart';
import 'package:provider/provider.dart';
class StudentsListScreen extends StatefulWidget {
  const StudentsListScreen({super.key});

  @override
  State<StudentsListScreen> createState() => _StudentsListScreenState();
}

class _StudentsListScreenState extends State<StudentsListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = Provider.of<StudentProvider>(context, listen: false);
      viewModel.loadStudents();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Management'),
        actions: [
          Consumer<StudentProvider>(
            builder: (context, viewModel, child) {
              return IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: viewModel.isLoading ? null : viewModel.loadStudents,
              );
            },
          ),
        ],
      ),
      body: Consumer<StudentProvider>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading && viewModel.studentsList.isEmpty) {
            return const LoadingIndicator(message: 'Loading students...');
          }

          if (viewModel.error.isNotEmpty) {
            return AppErrorWidget(
              errorMessage: viewModel.error,
              onRetry: viewModel.loadStudents,
            );
          }

          return Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: SearchBarWidget(
                  hintText: 'Search students by name, roll number...',
                  onSearchChanged: viewModel.setSearchQuery,
                ),
              ),

              // Results Summary
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${viewModel.filteredStudents.length} of ${viewModel.studentsList.length} students',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    if (viewModel.searchQuery.isNotEmpty)
                      TextButton(
                        onPressed: viewModel.clearFilters,
                        child: const Text('Clear filters'),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Students List
              Expanded(
                child: viewModel.filteredStudents.isEmpty
                    ? _buildEmptyState(viewModel)
                    : RefreshIndicator(
                  onRefresh: () => viewModel.loadStudents(),
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: viewModel.filteredStudents.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final student = viewModel.filteredStudents[index];
                      return StudentListItem(student: student);
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(StudentProvider viewModel) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.people_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              viewModel.searchQuery.isEmpty
                  ? 'No students found'
                  : 'No students match your search',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              viewModel.searchQuery.isEmpty
                  ? 'Students will appear here once they are registered'
                  : 'Try a different search term',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            if (viewModel.searchQuery.isNotEmpty)
              ElevatedButton(
                onPressed: viewModel.clearFilters,
                child: const Text('Clear Search'),
              ),
          ],
        ),
      ),
    );
  }
}