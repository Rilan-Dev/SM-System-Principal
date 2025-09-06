// models/dashboard_data_model.dart
class DashboardData {
  final int totalStudents;
  final int totalTeachers;
  final int totalClasses;
  final int presentToday;
  final int absentToday;
  final double totalPayments;
  final int pendingPayments;
  final int medicalRecords;
  final AttendanceStats attendanceStats;

  DashboardData({
    required this.totalStudents,
    required this.totalTeachers,
    required this.totalClasses,
    required this.presentToday,
    required this.absentToday,
    required this.totalPayments,
    required this.pendingPayments,
    required this.medicalRecords,
    required this.attendanceStats,
  });

  // Get attendance percentage from attendanceStats
  int get attendancePercentage => attendanceStats.percentage;

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      totalStudents: json['totalStudents'] ?? 0,
      totalTeachers: json['totalTeachers'] ?? 0,
      totalClasses: json['totalClasses'] ?? 0,
      presentToday: json['presentToday'] ?? 0,
      absentToday: json['absentToday'] ?? 0,
      totalPayments: json['totalPayments'] ?? 0.0,
      pendingPayments: json['pendingPayments'] ?? 0,
      medicalRecords: json['medicalRecords'] ?? 0,
      attendanceStats: AttendanceStats.fromJson(json['attendanceStats'] ?? {}),
    );
  }

  @override
  String toString() {
    return 'DashboardData(totalStudents: $totalStudents, totalTeachers: $totalTeachers, totalClasses: $totalClasses, presentToday: $presentToday, absentToday: $absentToday, attendancePercentage: $attendancePercentage, totalPayments: $totalPayments, pendingPayments: $pendingPayments, medicalRecords: $medicalRecords)';
  }
}

class AttendanceStats {
  final int present;
  final int absent;
  final int totalMarked;
  final int percentage;

  AttendanceStats({
    required this.present,
    required this.absent,
    required this.totalMarked,
    required this.percentage,
  });

  factory AttendanceStats.fromJson(Map<String, dynamic> json) {
    return AttendanceStats(
      present: json['present'] ?? 0,
      absent: json['absent'] ?? 0,
      totalMarked: json['total_marked'] ?? 0,
      percentage: json['percentage'] ?? 0,
    );
  }
}

// models/activity.dart
class Activity {
  final String type;
  final String title;
  final String description;
  final DateTime timestamp;
  final String icon;
  final String color;

  Activity({
    required this.type,
    required this.title,
    required this.description,
    required this.timestamp,
    required this.icon,
    required this.color,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      type: json['type'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      icon: json['icon'] ?? 'bell',
      color: json['color'] ?? 'blue',
    );
  }
}

class ActivityResponse {
  final List<Activity> activities;
  final int count;

  ActivityResponse({
    required this.activities,
    required this.count,
  });

  factory ActivityResponse.fromJson(Map<String, dynamic> json) {
    return ActivityResponse(
      activities: (json['activities'] as List)
          .map((activity) => Activity.fromJson(activity))
          .toList(),
      count: json['count'] ?? 0,
    );
  }
}

// models/alert.dart
class Alert {
  final String type;
  final String title;
  final String description;
  final String priority;
  final String icon;
  final String color;
  final String actionUrl;

  Alert({
    required this.type,
    required this.title,
    required this.description,
    required this.priority,
    required this.icon,
    required this.color,
    required this.actionUrl,
  });

  factory Alert.fromJson(Map<String, dynamic> json) {
    return Alert(
      type: json['type'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      priority: json['priority'] ?? '',
      icon: json['icon'] ?? '',
      color: json['color'] ?? '',
      actionUrl: json['action_url'] ?? '',
    );
  }
}

class AlertResponse {
  final List<Alert> alerts;
  final int count;

  AlertResponse({
    required this.alerts,
    required this.count,
  });

  factory AlertResponse.fromJson(Map<String, dynamic> json) {
    return AlertResponse(
      alerts: (json['alerts'] as List)
          .map((alert) => Alert.fromJson(alert))
          .toList(),
      count: json['count'] ?? 0,
    );
  }
}