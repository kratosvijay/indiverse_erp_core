import 'package:cloud_firestore/cloud_firestore.dart';

class StudentExitLog {
  final String id;
  final String schoolId;
  final String studentId;
  final String studentName;
  final String classId;
  final String sectionId;
  final DateTime exitTime;
  final String reason;
  final String approvedBy;
  final String verifiedBy;
  final String pickupPersonId;
  final String pickupPersonName;
  final String gatePassId;
  final DateTime createdAt;

  StudentExitLog({
    required this.id,
    required this.schoolId,
    required this.studentId,
    required this.studentName,
    required this.classId,
    required this.sectionId,
    required this.exitTime,
    required this.reason,
    required this.approvedBy,
    required this.verifiedBy,
    required this.pickupPersonId,
    required this.pickupPersonName,
    required this.gatePassId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'studentId': studentId,
      'studentName': studentName,
      'classId': classId,
      'sectionId': sectionId,
      'exitTime': Timestamp.fromDate(exitTime),
      'reason': reason,
      'approvedBy': approvedBy,
      'verifiedBy': verifiedBy,
      'pickupPersonId': pickupPersonId,
      'pickupPersonName': pickupPersonName,
      'gatePassId': gatePassId,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory StudentExitLog.fromMap(Map<String, dynamic> map, String docId) {
    return StudentExitLog(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      exitTime: (map['exitTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      reason: map['reason'] ?? '',
      approvedBy: map['approvedBy'] ?? '',
      verifiedBy: map['verifiedBy'] ?? '',
      pickupPersonId: map['pickupPersonId'] ?? '',
      pickupPersonName: map['pickupPersonName'] ?? '',
      gatePassId: map['gatePassId'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
