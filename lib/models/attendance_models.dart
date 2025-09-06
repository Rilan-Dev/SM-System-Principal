import 'package:json_annotation/json_annotation.dart';

part 'attendance_models.g.dart';

@JsonSerializable()
class AttendanceRecord {
  final int id;
  final int student;
  @JsonKey(name: 'student_name')
  final String? studentName;
  @JsonKey(name: 'student_class')
  final String? studentClass;
  @JsonKey(name: 'student_section')
  final String? studentSection;
  final String date;
  @JsonKey(name: 'is_present')
  final bool isPresent;
  final String? remarks;
  @JsonKey(name: 'marked_by')
  final int? markedBy;
  @JsonKey(name: 'created_at')
  final String createdAt;
  
  AttendanceRecord({
    required this.id,
    required this.student,
    this.studentName,
    this.studentClass,
    this.studentSection,
    required this.date,
    required this.isPresent,
    this.remarks,
    this.markedBy,
    required this.createdAt,
  });
  
  factory AttendanceRecord.fromJson(Map<String, dynamic> json) =>
      _$AttendanceRecordFromJson(json);
  
  Map<String, dynamic> toJson() => _$AttendanceRecordToJson(this);
}

@JsonSerializable()
class AttendanceSummary {
  final int id;
  final String date;
  @JsonKey(name: 'total_students')
  final int totalStudents;
  @JsonKey(name: 'present_count')
  final int presentCount;
  @JsonKey(name: 'absent_count')
  final int absentCount;
  @JsonKey(name: 'attendance_percentage')
  final double attendancePercentage;
  @JsonKey(name: 'class_name')
  final String? className;
  @JsonKey(name: 'section_name')
  final String? sectionName;
  
  AttendanceSummary({
    required this.id,
    required this.date,
    required this.totalStudents,
    required this.presentCount,
    required this.absentCount,
    required this.attendancePercentage,
    this.className,
    this.sectionName,
  });
  
  factory AttendanceSummary.fromJson(Map<String, dynamic> json) =>
      _$AttendanceSummaryFromJson(json);
  
  Map<String, dynamic> toJson() => _$AttendanceSummaryToJson(this);
}

@JsonSerializable()
class Teacher {
  final int id;
  @JsonKey(name: 'user_id')
  final int userId;
  @JsonKey(name: 'first_name')
  final String firstName;
  @JsonKey(name: 'last_name')
  final String lastName;
  final String email;
  final String? phone;
  @JsonKey(name: 'employee_id')
  final String? employeeId;
  final String? subject;
  @JsonKey(name: 'is_active')
  final bool isActive;
  
  Teacher({
    required this.id,
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phone,
    this.employeeId,
    this.subject,
    required this.isActive,
  });
  
  factory Teacher.fromJson(Map<String, dynamic> json) =>
      _$TeacherFromJson(json);
  
  Map<String, dynamic> toJson() => _$TeacherToJson(this);
  
  String get fullName => '$firstName $lastName';
}
