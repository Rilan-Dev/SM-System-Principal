// views/teachers/teachers_list_screen.dart
import 'package:flutter/material.dart';
import 'package:principal_edusync/Views/Home/widgets/error_widget.dart';
import 'package:principal_edusync/Views/Home/widgets/loading_indicator.dart';
import 'package:principal_edusync/Views/Home/widgets/search_bar.dart';
import 'package:principal_edusync/Views/teacher/widgets/teacher_list_item.dart';
import 'package:principal_edusync/providers/teacher_provider.dart';
import 'package:provider/provider.dart';

class TeachersListScreen extends StatefulWidget {
  const TeachersListScreen({super.key});

  @override
  State<TeachersListScreen> createState() => _TeachersListScreenState();
}

class _TeachersListScreenState extends State<TeachersListScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final teacherProvider = Provider.of<TeacherProvider>(context, listen: false);
      teacherProvider.loadTeachers();
      setState(() {
        _isInitialized = true;
      });
    });

    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      final teacherProvider = Provider.of<TeacherProvider>(context, listen: false);
      if (teacherProvider.hasNextPage && !teacherProvider.isLoading) {
        teacherProvider.loadTeachers(loadMore: true);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final teacherProvider = Provider.of<TeacherProvider>(context);

    // Show loading indicator until provider is properly initialized
    if (!_isInitialized) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Teacher Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: teacherProvider.refreshTeachers,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBarWidget(
              onSearchChanged: teacherProvider.searchTeachers,
              hintText: 'Search teachers by name, phone, or email...',
            ),
          ),

          // Results Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${teacherProvider.totalCount} teachers found',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
                if (teacherProvider.isLoading)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Teachers List
          Expanded(
            child: _buildContent(teacherProvider),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(TeacherProvider teacherProvider) {
    if (teacherProvider.isLoading && teacherProvider.teachersList.isEmpty) {
      return const LoadingIndicator(message: 'Loading teachers...');
    }

    if (teacherProvider.error.isNotEmpty) {
      return AppErrorWidget(
        errorMessage: teacherProvider.error,
        onRetry: teacherProvider.refreshTeachers,
      );
    }

    if (teacherProvider.teachersList.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.school, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No teachers found',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              'Try adjusting your search or check back later',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: teacherProvider.refreshTeachers,
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: teacherProvider.teachersList.length + (teacherProvider.hasNextPage ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == teacherProvider.teachersList.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final teacher = teacherProvider.teachersList[index];
          return TeacherListItem(teacher: teacher);
        },
      ),
    );
  }
}