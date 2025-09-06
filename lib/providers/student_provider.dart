import 'package:principal_edusync/global/dio_client.dart';
import 'package:flutter/material.dart';
import 'package:principal_edusync/models/student_list.model.dart';
import 'package:principal_edusync/services/dashboard_service.dart';
import '../models/student.dart';
import '../models/message.dart';
import '../services/student_message_service.dart';

class StudentProvider extends ChangeNotifier {
  late final DioClient _dioClient;
  late final StudentMessageService _studentMessageService;
  late final DashboardService _dashboardService;

  StudentProvider(this._dioClient) {
    _studentMessageService = StudentMessageService(_dioClient);
    _dashboardService = DashboardService(_dioClient);
  }

  List<StudentList> _studentsList = [];
  List<StudentList> _filteredStudents = [];
  bool _isLoading = false;
  String _error = '';
  String _searchQuery = '';

  List<StudentList> get studentsList => _studentsList;
  List<StudentList> get filteredStudents => _filteredStudents;
  bool get isLoading => _isLoading;
  String get error => _error;
  String get searchQuery => _searchQuery;


  Future<void> loadStudents() async {
    if (_isLoading) return;

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _studentsList = await _dashboardService.getStudentsList();
      _applyFilters();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    if (_searchQuery.isEmpty) {
      _filteredStudents = List.from(_studentsList);
    } else {
      final query = _searchQuery.toLowerCase();
      _filteredStudents = _studentsList.where((student) {
        return student.fullName.toLowerCase().contains(query) ||
            student.rollNumber.toLowerCase().contains(query) ||
            student.fatherName.toLowerCase().contains(query) ||
            student.fatherPhone.contains(query) ||
            student.classDetails.name.toLowerCase().contains(query);
      }).toList();
    }
  }

  void clearFilters() {
    _searchQuery = '';
    _applyFilters();
    notifyListeners();
  }


  Student? _profile;
  List<Message> _messages = [];

  Student? get profile => _profile;
  List<Message> get messages => _messages;

  Future<void> loadProfile() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await _studentMessageService.getStudentProfile();
      // if (response['results'] != null && response['results'].isNotEmpty) {
      _profile = Student.fromJson(response);
      // }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMessages() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await _studentMessageService.getMyMessages();
      _messages = response.map<Message>((json) => Message.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> markMessageAsRead(int messageId) async {
    try {
      await _studentMessageService.markMessageAsRead(messageId);

      // Update local message status
      final messageIndex = _messages.indexWhere((msg) => msg.id == messageId);
      if (messageIndex != -1) {
        _messages[messageIndex] = Message.fromJson({
          ..._messages[messageIndex].toJson(),
          'is_read': true,
        });
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  void clearError() {
    _error = '';
    notifyListeners();
  }
}
