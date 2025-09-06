// models/teacher.dart
class TeacherListModel {
  final int id;
  final UserDetails userDetails;
  final String fullName;
  final String phoneNumber;
  final String fatherOrHusbandName;
  final String fatherOrHusbandPhone;
  final DateTime createdAt;
  final int userId;

  TeacherListModel({
    required this.id,
    required this.userDetails,
    required this.fullName,
    required this.phoneNumber,
    required this.fatherOrHusbandName,
    required this.fatherOrHusbandPhone,
    required this.createdAt,
    required this.userId,
  });

  factory TeacherListModel.fromJson(Map<String, dynamic> json) {
    return TeacherListModel(
      id: json['id'],
      userDetails: UserDetails.fromJson(json['user_details'] ?? {}),
      fullName: json['full_name'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      fatherOrHusbandName: json['father_or_husband_name'] ?? '',
      fatherOrHusbandPhone: json['father_or_husband_phone'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
      userId: json['user'] ?? 0,
    );
  }
}

class UserDetails {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String role;
  final bool isActive;
  final DateTime createdAt;

  UserDetails({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.isActive,
    required this.createdAt,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      role: json['role'] ?? '',
      isActive: json['is_active'] ?? false,
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
    );
  }
}

class TeacherResponse {
  final int count;
  final String? next;
  final String? previous;
  final List<TeacherListModel> results;

  TeacherResponse({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory TeacherResponse.fromJson(Map<String, dynamic> json) {
    return TeacherResponse(
      count: json['count'] ?? 0,
      next: json['next'],
      previous: json['previous'],
      results: (json['results'] as List)
          .map((teacher) => TeacherListModel.fromJson(teacher))
          .toList(),
    );
  }
}