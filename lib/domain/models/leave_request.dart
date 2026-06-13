import 'package:cloud_firestore/cloud_firestore.dart';

enum LeaveStatus {
  pending,
  approved,
  rejected;

  String get value {
    switch (this) {
      case LeaveStatus.pending: return 'pending';
      case LeaveStatus.approved: return 'approved';
      case LeaveStatus.rejected: return 'rejected';
    }
  }

  static LeaveStatus fromValue(String val) {
    return LeaveStatus.values.firstWhere(
      (e) => e.value == val,
      orElse: () => LeaveStatus.pending,
    );
  }
}

class LeaveRequest {
  final String id;
  final String schoolId;
  final String applicantId; // UID of parent or teacher
  final String applicantRole; // 'teacher' | 'student'
  final DateTime startDate;
  final DateTime endDate;
  final String reason;
  final LeaveStatus status;
  final String approvedById; // Principal/Admin UID who approved/rejected
  final DateTime createdAt;

  LeaveRequest({
    required this.id,
    required this.schoolId,
    required this.applicantId,
    required this.applicantRole,
    required this.startDate,
    required this.endDate,
    required this.reason,
    required this.status,
    this.approvedById = '',
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'applicantId': applicantId,
      'applicantRole': applicantRole,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'reason': reason,
      'status': status.value,
      'approvedById': approvedById,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory LeaveRequest.fromMap(Map<String, dynamic> map, String docId) {
    return LeaveRequest(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      applicantId: map['applicantId'] ?? '',
      applicantRole: map['applicantRole'] ?? '',
      startDate: (map['startDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endDate: (map['endDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      reason: map['reason'] ?? '',
      status: LeaveStatus.fromValue(map['status'] ?? ''),
      approvedById: map['approvedById'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
