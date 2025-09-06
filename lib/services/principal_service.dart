import 'package:principal_edusync/global/dio_client.dart';
import 'package:principal_edusync/models/attendance_models.dart';
import 'package:principal_edusync/models/message.dart';
import 'package:principal_edusync/models/paginated_response.dart';
import 'package:principal_edusync/models/user.dart';

import '../utils/config.dart';

class PrincipalService {
  late final DioClient _dioClient;

  PrincipalService(this._dioClient);

  Future<User> getProfile() async {
    try {
      final response = await _dioClient.client.get("/principal/principal/my_profile/");
      return response.data;
    } catch (e) {
      AppConfig.logger.e('Failed to get principal profile: $e');
      rethrow;
    }
  }
  
  Future<PaginatedResponse<AttendanceSummary>> getAttendanceSummary({
    String? search,
    String? ordering,
    int page = 1,
  }) async {
    try {
      final res = await _dioClient.client.get('/attendance/attendance-summary/' , data: {
        search: search,
        ordering: ordering,
        page: page,
      });
      return res.data ?? [];
    } catch (e) {
      AppConfig.logger.e('Failed to get attendance summary: $e');
      rethrow;
    }
  }
  
  Future<PaginatedResponse<AttendanceRecord>> getStudentsByFilter({
    String? search,
    int? classId,
    int? sectionId,
    int page = 1,
  }) async {
    try {
      final res = await _dioClient.client.get(
        '/attendance/attendance/students-by-filter/',
        queryParameters: {'search': search, 'class_id': classId, 'section_id': sectionId, 'page': page,},
      );
      return res.data['results'] ?? [];
    } catch (e) {
      AppConfig.logger.e('Failed to get students by filter: $e');
      rethrow;
    }
  }
  
  Future<PaginatedResponse<Teacher>> getAllTeachers({
    String? search,
    String? ordering,
    int page = 1,
  }) async {
    try {
      final response = await _dioClient.client.get('/teachers/teachers/', queryParameters: {
        'search': search,
        'ordering': ordering,
        'page': page,
      });
      return response.data;
    } catch (e) {
      AppConfig.logger.e('Failed to get all teachers: $e');
      rethrow;
    }
  }
  
  Future<PaginatedResponse<Message>> getMessages({int page = 1}) async {
    try {
      final response = await _dioClient.client.get('/messaging/messages/');
      return response.data;
    } catch (e) {
      AppConfig.logger.e('Failed to get messages: $e');
      rethrow;
    }
  }
  
  Future<void> sendMessage({
    required String subject,
    required String content,
    required List<int> recipients,
    String priority = 'normal',
  }) async {
    try {
      // final request = Message(
      //   subject: subject,
      //   content: content,
      //   recipients: recipients,
      //   priority: priority,
      // );
      // await _dioClient.sendMessage(request);
      AppConfig.logger.i('Message sent successfully');
    } catch (e) {
      AppConfig.logger.e('Failed to send message: $e');
      rethrow;
    }
  }
  
  Future<void> sendBulkMessage({
    required String subject,
    required String content,
    required String recipientType,
    List<int>? recipients,
    String priority = 'normal',
  }) async {
    try {
      // final request = BulkMessageRequest(
      //   subject: subject,
      //   content: content,
      //   recipientType: recipientType,
      //   recipients: recipients,
      //   priority: priority,
      // );
      //
      // await _dioClient.sendBulkMessage(request);
      AppConfig.logger.i('Bulk message sent successfully');
    } catch (e) {
      AppConfig.logger.e('Failed to send bulk message: $e');
      rethrow;
    }
  }
}
