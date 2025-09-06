// import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';
// import 'package:logger/logger.dart';
// import 'package:principal_edusync/models/attendance_models.dart';
// import 'package:principal_edusync/models/auth_models.dart';
// import 'package:principal_edusync/models/message.dart';
// import 'package:principal_edusync/models/paginated_response.dart';
// import 'package:principal_edusync/models/user.dart';
// import 'package:principal_edusync/utils/secure_storage.dart';
// import 'package:retrofit/retrofit.dart';
// import '../../utils/config.dart';
//
// part 'api_client.g.dart';
//
// @RestApi()
// abstract class ApiClient {
//   factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;
//
//   // Auth endpoints
//   @POST('/auth/login/')
//   Future<LoginResponse> login(@Body() LoginRequest request);
//
//   @POST('/auth/token/refresh/')
//   Future<LoginResponse> refreshToken(@Body() RefreshTokenRequest request);
//
//   @POST('/auth/logout/')
//   Future<void> logout();
//
//   @POST('/auth/logout-all/')
//   Future<void> logoutAll();
//
//   @GET('/auth/users/profile/')
//   Future<User> getUserProfile();
//
//   // Principal endpoints
//   @GET('/principal/principal/my_profile/')
//   Future<User> getPrincipalProfile();
//
//   // Attendance endpoints
//   @GET('/attendance/attendance-summary/')
//   Future<PaginatedResponse<AttendanceSummary>> getAttendanceSummary({
//     @Query('search') String? search,
//     @Query('ordering') String? ordering,
//     @Query('page') int? page,
//   });
//
//   @GET('/attendance/attendance/')
//   Future<PaginatedResponse<AttendanceRecord>> getAttendanceRecords({
//     @Query('search') String? search,
//     @Query('ordering') String? ordering,
//     @Query('page') int? page,
//   });
//
//   @GET('/attendance/attendance/students-by-filter/')
//   Future<PaginatedResponse<AttendanceRecord>> getStudentsByFilter({
//     @Query('search') String? search,
//     @Query('class') String? className,
//     @Query('section') String? section,
//     @Query('page') int? page,
//   });
//
//   @GET('/attendance/attendance/all-teachers/')
//   Future<PaginatedResponse<Teacher>> getAllTeachers({
//     @Query('search') String? search,
//     @Query('ordering') String? ordering,
//     @Query('page') int? page,
//   });
//
//   // Messaging endpoints
//   @GET('/messaging/messages/my-messages/')
//   Future<PaginatedResponse<Message>> getMyMessages({
//     @Query('page') int? page,
//   });
//
//   @GET('/messaging/messages/')
//   Future<PaginatedResponse<Message>> getMessages({
//     @Query('page') int? page,
//   });
//
//   @POST('/messaging/messages/')
//   Future<Message> sendMessage(@Body() Message request);
//
//   @POST('/messaging/messages/send-bulk/')
//   Future<void> sendBulkMessage(@Body() Message request);
// }
//
// class ApiClientFactory {
//   static ApiClient? _instance;
//   static Dio? _dio;
//
//   static ApiClient getInstance() {
//     _instance ??= ApiClient(_createDio());
//     return _instance!;
//   }
//
//   static Dio _createDio() {
//     if (_dio != null) return _dio!;
//     final Logger logger = Logger();
//
//     _dio = Dio(BaseOptions(
//       baseUrl: AppConfig.apiBaseUrl,
//       connectTimeout: const Duration(seconds: 15),
//       receiveTimeout: const Duration(seconds: 15),
//       sendTimeout: const Duration(seconds: 15),
//       headers: {
//         'Content-Type': 'application/json',
//         'Accept': 'application/json',
//       },
//     ));
//
//     // Add auth interceptor
//     _dio!.interceptors.add(AuthInterceptor());
//
//     if (kDebugMode) {
//       _dio?.interceptors.add(InterceptorsWrapper(
//         onRequest: (options, handler) {
//           logger.i('📤 REQUEST => [${options.method}] ${options.uri}');
//           logger.d('Headers: ${options.headers}');
//           if (options.data != null) logger.d('Body: ${options.data}');
//           return handler.next(options);
//         },
//         onResponse: (response, handler) {
//           logger.i('📥 RESPONSE => [${response.statusCode}] ${response.requestOptions.uri}');
//           logger.d('Response Data: ${response.data}');
//           return handler.next(response);
//         },
//         onError: (DioException e, handler) {
//           logger.e('❌ ERROR => [${e.response?.statusCode}] ${e.requestOptions.uri}');
//           logger.e('Error Data: ${e.response?.data}');
//           return handler.next(e);
//         },
//       ));
//     }
//
//     // Add retry interceptor
//     _dio!.interceptors.add(RetryInterceptor());
//
//     return _dio!;
//   }
//
//   static void reset() {
//     _instance = null;
//     _dio = null;
//   }
// }
//
// class AuthInterceptor extends Interceptor {
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
//     // Skip auth for login and refresh endpoints
//     if (options.path.contains('/auth/login/') || options.path.contains('/auth/token/refresh/')) {
//       return handler.next(options);
//     }
//
//     final token = await StorageService.getAccessToken();
//     if (token != null) {
//       options.headers['Authorization'] = 'Bearer $token';
//     }
//
//     handler.next(options);
//   }
//
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) async {
//     if (err.response?.statusCode == 401) {
//       // Try to refresh token
//       final refreshed = await _refreshToken();
//       if (refreshed) {
//         // Retry original request
//         final token = await StorageService.getAccessToken();
//         if (token != null) {
//           err.requestOptions.headers['Authorization'] = 'Bearer $token';
//           try {
//             final response = await Dio().fetch(err.requestOptions);
//             return handler.resolve(response);
//           } catch (e) {
//             // If retry fails, continue with original error
//           }
//         }
//       } else {
//         // Refresh failed, clear tokens and force logout
//         await StorageService.clearAll();
//         // TODO: Navigate to login screen
//       }
//     }
//
//     handler.next(err);
//   }
//
//   Future<bool> _refreshToken() async {
//     try {
//       final refreshToken = await SecureStorage.getRefreshToken();
//       if (refreshToken == null) return false;
//
//       final dio = Dio(BaseOptions(baseUrl: AppConfig.apiBaseUrl));
//       final response = await dio.post(
//         '/auth/token/refresh/',
//         data: {'refresh': refreshToken},
//       );
//
//       if (response.statusCode == 200) {
//         final loginResponse = LoginResponse.fromJson(response.data);
//         await SecureStorage.saveTokens(
//           accessToken: loginResponse.access,
//           refreshToken: loginResponse.refresh,
//           expiresAt: loginResponse.expiresIn != null ? DateTime.now().add(Duration(seconds: loginResponse.expiresIn!)) : null,
//         );
//         return true;
//       }
//     } catch (e) {
//       AppConfig.logger.e('Token refresh failed: $e');
//     }
//
//     return false;
//   }
// }
//
// class RetryInterceptor extends Interceptor {
//   static const int maxRetries = 3;
//   static const Duration baseDelay = Duration(seconds: 1);
//
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) async {
//     if (_shouldRetry(err)) {
//       final retryCount = err.requestOptions.extra['retryCount'] ?? 0;
//
//       if (retryCount < maxRetries) {
//         err.requestOptions.extra['retryCount'] = retryCount + 1;
//
//         // Exponential backoff
//         final delay = Duration(
//           milliseconds: baseDelay.inMilliseconds * (1 << retryCount),
//         );
//
//         await Future.delayed(delay);
//
//         try {
//           final response = await Dio().fetch(err.requestOptions);
//           return handler.resolve(response);
//         } catch (e) {
//           // Continue with original error if retry fails
//         }
//       }
//     }
//
//     handler.next(err);
//   }
//
//   bool _shouldRetry(DioException err) {
//     // Only retry on network errors or 5xx server errors for GET requests
//     return err.requestOptions.method == 'GET' &&
//         (err.type == DioExceptionType.connectionTimeout ||
//             err.type == DioExceptionType.receiveTimeout ||
//             err.type == DioExceptionType.connectionError ||
//             (err.response?.statusCode != null && err.response!.statusCode! >= 500));
//   }
// }
