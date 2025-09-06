// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceRecord _$AttendanceRecordFromJson(Map<String, dynamic> json) =>
    AttendanceRecord(
      id: (json['id'] as num).toInt(),
      student: (json['student'] as num).toInt(),
      studentName: json['student_name'] as String?,
      studentClass: json['student_class'] as String?,
      studentSection: json['student_section'] as String?,
      date: json['date'] as String,
      isPresent: json['is_present'] as bool,
      remarks: json['remarks'] as String?,
      markedBy: (json['marked_by'] as num?)?.toInt(),
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$AttendanceRecordToJson(AttendanceRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'student': instance.student,
      'student_name': instance.studentName,
      'student_class': instance.studentClass,
      'student_section': instance.studentSection,
      'date': instance.date,
      'is_present': instance.isPresent,
      'remarks': instance.remarks,
      'marked_by': instance.markedBy,
      'created_at': instance.createdAt,
    };

AttendanceSummary _$AttendanceSummaryFromJson(Map<String, dynamic> json) =>
    AttendanceSummary(
      id: (json['id'] as num).toInt(),
      date: json['date'] as String,
      totalStudents: (json['total_students'] as num).toInt(),
      presentCount: (json['present_count'] as num).toInt(),
      absentCount: (json['absent_count'] as num).toInt(),
      attendancePercentage: (json['attendance_percentage'] as num).toDouble(),
      className: json['class_name'] as String?,
      sectionName: json['section_name'] as String?,
    );

Map<String, dynamic> _$AttendanceSummaryToJson(AttendanceSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'total_students': instance.totalStudents,
      'present_count': instance.presentCount,
      'absent_count': instance.absentCount,
      'attendance_percentage': instance.attendancePercentage,
      'class_name': instance.className,
      'section_name': instance.sectionName,
    };

Teacher _$TeacherFromJson(Map<String, dynamic> json) => Teacher(
      id: (json['id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      employeeId: json['employee_id'] as String?,
      subject: json['subject'] as String?,
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$TeacherToJson(Teacher instance) => <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'phone': instance.phone,
      'employee_id': instance.employeeId,
      'subject': instance.subject,
      'is_active': instance.isActive,
    };
