
import 'package:dio/dio.dart';
import 'package:principal_edusync/global/dio_client.dart';
import 'package:principal_edusync/models/attendance_models.dart';
import 'package:principal_edusync/models/dashboard_data_model.dart';
import 'package:principal_edusync/models/student_list.model.dart';

import '../models/student.dart';

class DashboardService {
  late final DioClient _dioClient;

  DashboardService(this._dioClient);

  Future<DashboardData> getDashboardData() async {
    try {
      final response = await _dioClient.client.get('/reports/dashboard/analytics/');
      print('API Response: ${response.data}');
      return DashboardData.fromJson(response.data);
    } on DioException catch (e) {
      throw _dioClient.handleError(e);
    }
  }

  // services/dashboard_service.dart - More robust version
  Future<List<StudentList>> getStudentsList({Map<String, dynamic>? filters}) async {
    try {
      final response = await _dioClient.client.get(
        '/students/students/',
        queryParameters: filters,
      );

      List<dynamic> studentsData;

      if (response.data is List) {
        // API returns array directly: [{...}, {...}]
        studentsData = response.data;
      } else if (response.data is Map && response.data.containsKey('results')) {
        // API returns object with results key: {"results": [{...}, {...}]}
        studentsData = response.data['results'];
      } else {
        throw Exception('Invalid response format from students API: ${response.data}');
      }

      return studentsData
          .map((student) => StudentList.fromJson(student))
          .toList();
    } on DioException catch (e) {
      throw _dioClient.handleError(e);
    }
  }

  Future<Student> getStudentDetail(int id) async {
    try {
      final response = await _dioClient.client.get('/students/students/$id/');
      return Student.fromJson(response.data);
    } on DioException catch (e) {
      throw _dioClient.handleError(e);
    }
  }

  Future<List<Teacher>> getTeachers({Map<String, dynamic>? filters}) async {
    try {
      final response = await _dioClient.client.get(
        '/teachers/teachers/',
        queryParameters: filters,
      );
      return (response.data['results'] as List)
          .map((teacher) => Teacher.fromJson(teacher))
          .toList();
    } on DioException catch (e) {
      throw _dioClient.handleError(e);
    }
  }

  Future<List<AttendanceRecord>> getAttendanceRecords({
    required String date,
    String? classId,
    String? sectionId,
  }) async {
    try {
      final Map<String, dynamic> params = {'date': date};
      if (classId != null && classId != 'all') params['class_id'] = classId;
      if (sectionId != null && sectionId != 'all') params['section_id'] = sectionId;

      final response = await _dioClient.client.get(
        '/attendance/attendance/',
        queryParameters: params,
      );
      return (response.data['results'] as List)
          .map((record) => AttendanceRecord.fromJson(record))
          .toList();
    } on DioException catch (e) {
      throw _dioClient.handleError(e);
    }
  }

// services/dashboard_service.dart - Add this method
  Future<ActivityResponse> getRecentActivities() async {
    try {
      final response = await _dioClient.client.get('/reports/dashboard/recent-activity/');
      return ActivityResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Failed to load recent activities: ${e.message}');
    }
  }

// services/api_service.dart - Add this method
  Future<AlertResponse> getAlerts() async {
    try {
      final response = await _dioClient.client.get('/reports/dashboard/alerts/');
      return AlertResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Failed to load alerts: ${e.message}');
    }
  }
}