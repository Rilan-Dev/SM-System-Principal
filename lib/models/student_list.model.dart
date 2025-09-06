// models/student.dart
class StudentList {
  final int id;
  final UserDetails userDetails;
  final ClassDetails classDetails;
  final SectionDetails sectionDetails;
  final String fullName;
  final String rollNumber;
  final String fatherName;
  final String fatherPhone;
  final String phoneNumber;
  final DateTime createdAt;
  final int userId;
  final int classId;
  final int sectionId;

  StudentList({
    required this.id,
    required this.userDetails,
    required this.classDetails,
    required this.sectionDetails,
    required this.fullName,
    required this.rollNumber,
    required this.fatherName,
    required this.fatherPhone,
    required this.phoneNumber,
    required this.createdAt,
    required this.userId,
    required this.classId,
    required this.sectionId,
  });

  factory StudentList.fromJson(Map<String, dynamic> json) {
    return StudentList(
      id: json['id'] ?? 0,
      userDetails: UserDetails.fromJson(json['user_details'] ?? {}),
      classDetails: ClassDetails.fromJson(json['class_details'] ?? {}),
      sectionDetails: SectionDetails.fromJson(json['section_details'] ?? {}),
      fullName: json['full_name'] ?? '',
      rollNumber: json['roll_number'] ?? '',
      fatherName: json['father_name'] ?? '',
      fatherPhone: json['father_phone'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
      userId: json['user'] ?? 0,
      classId: json['class_id'] ?? 0,
      sectionId: json['section_id'] ?? 0,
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

class ClassDetails {
  final int id;
  final List<SectionDetails> sections;
  final String name;
  final DateTime createdAt;

  ClassDetails({
    required this.id,
    required this.sections,
    required this.name,
    required this.createdAt,
  });

  factory ClassDetails.fromJson(Map<String, dynamic> json) {
    return ClassDetails(
      id: json['id'] ?? 0,
      sections: (json['sections'] as List? ?? [])
          .map((section) => SectionDetails.fromJson(section))
          .toList(),
      name: json['name'] ?? '',
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
    );
  }
}

class SectionDetails {
  final int id;
  final String name;
  final DateTime createdAt;
  final int classId;

  SectionDetails({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.classId,
  });

  factory SectionDetails.fromJson(Map<String, dynamic> json) {
    return SectionDetails(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
      classId: json['class_id'] ?? 0,
    );
  }
}