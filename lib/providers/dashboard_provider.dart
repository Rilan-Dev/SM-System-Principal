import 'package:flutter/foundation.dart';
import 'package:principal_edusync/global/dio_client.dart';
import 'package:principal_edusync/models/dashboard_data_model.dart';
import 'package:principal_edusync/services/dashboard_service.dart';

class DashboardViewModel with ChangeNotifier {
  late final DioClient _dioClient;
  late final DashboardService _dashboardService;

  DashboardViewModel(this._dioClient) {
    _dashboardService = DashboardService(_dioClient);
  }

  DashboardData _dashboardData = DashboardData(
    totalStudents: 0,
    totalTeachers: 0,
    totalClasses: 0,
    presentToday: 0,
    absentToday: 0,
    totalPayments: 0,
    pendingPayments: 0,
    medicalRecords: 0,
    attendanceStats: AttendanceStats(present: 0, absent: 0, totalMarked: 0, percentage: 0),
  );


  List<Activity> _recentActivities = [];
  List<Alert> _alerts = [];
  bool _isLoading = false;
  String _error = '';

  DashboardData get dashboardData => _dashboardData;
  List<Activity> get recentActivities => _recentActivities;
  List<Alert> get alerts => _alerts;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> loadDashboardData() async {
    if (_isLoading) return;

    _isLoading = true;
    _error = '';

    // Use Future.microtask to defer the notification until after the build phase
    Future.microtask(() => notifyListeners());

    try {
      final data = await _dashboardService.getDashboardData();
      print('Parsed Dashboard Data: $data');
      _dashboardData = data;

      // Load additional data
      await _loadAlerts();

      // Load activities only if you have a proper endpoint
      await _loadRecentActivities();

    } catch (e) {
      _error = e.toString();
      print('Error loading dashboard data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

// view_models/dashboard_view_model.dart - Update the _loadRecentActivities method
  Future<void> _loadRecentActivities() async {
    try {
      final activityResponse = await _dashboardService.getRecentActivities();
      _recentActivities = activityResponse.activities;
    } catch (e) {
      print('Error loading recent activities: $e');
      _recentActivities = []; // Ensure it's always an empty list on error
    }
  }

// view_models/dashboard_view_model.dart - Update the _loadAlerts method
  Future<void> _loadAlerts() async {
    try {
      final alertResponse = await _dashboardService.getAlerts();
      _alerts = alertResponse.alerts;
    } catch (e) {
      // Handle error but don't break the whole dashboard
      print('Error loading alerts: $e');
    }
  }
}