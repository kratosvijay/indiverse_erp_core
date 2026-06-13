import 'package:cloud_firestore/cloud_firestore.dart';

class StudentReentryLog {
  final String id;
  final String schoolId;
  final String studentId;
  final String studentName;
  final String exitLogId;
  final DateTime reentryTime;
  final String reason;
  final String recordedBy;
  final DateTime createdAt;

  StudentReentryLog({
    required this.id,
    required this.schoolId,
    required this.studentId,
    required this.studentName,
    required this.exitLogId,
    required this.reentryTime,
    required this.reason,
    required this.recordedBy,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'studentId': studentId,
      'studentName': studentName,
      'exitLogId': exitLogId,
      'reentryTime': Timestamp.fromDate(reentryTime),
      'reason': reason,
      'recordedBy': recordedBy,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory StudentReentryLog.fromMap(Map<String, dynamic> map, String docId) {
    return StudentReentryLog(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      exitLogId: map['exitLogId'] ?? '',
      reentryTime: (map['reentryTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      reason: map['reason'] ?? '',
      recordedBy: map['recordedBy'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
