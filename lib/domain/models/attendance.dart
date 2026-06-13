import 'package:cloud_firestore/cloud_firestore.dart';

enum AttendanceStatus {
  present,
  absent,
  halfDay,
  leave;

  String get value {
    switch (this) {
      case AttendanceStatus.present: return 'present';
      case AttendanceStatus.absent: return 'absent';
      case AttendanceStatus.halfDay: return 'half_day';
      case AttendanceStatus.leave: return 'leave';
    }
  }

  static AttendanceStatus fromValue(String val) {
    return AttendanceStatus.values.firstWhere(
      (e) => e.value == val,
      orElse: () => AttendanceStatus.present,
    );
  }
}

class Attendance {
  final String id;
  final String schoolId;
  final String studentId;
  final String date; // Format: "yyyy-MM-dd"
  final AttendanceStatus status;
  final String markedById; // Teacher UID
  final DateTime timestamp;

  Attendance({
    required this.id,
    required this.schoolId,
    required this.studentId,
    required this.date,
    required this.status,
    required this.markedById,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'studentId': studentId,
      'date': date,
      'status': status.value,
      'markedById': markedById,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }

  factory Attendance.fromMap(Map<String, dynamic> map, String docId) {
    return Attendance(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      studentId: map['studentId'] ?? '',
      date: map['date'] ?? '',
      status: AttendanceStatus.fromValue(map['status'] ?? ''),
      markedById: map['markedById'] ?? '',
      timestamp: (map['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
