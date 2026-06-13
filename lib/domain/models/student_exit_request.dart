import 'package:cloud_firestore/cloud_firestore.dart';

class StudentExitRequest {
  final String id;
  final String schoolId;
  final String studentId;
  final String studentName;
  final String classId;
  final String sectionId;
  final String reason;
  final DateTime exitDate;
  final String exitTime;
  final String pickupPersonId;
  final String pickupPersonName;
  final bool emergencyFlag;
  final String? medicalDocUrl;
  final String status; // pending, approved, rejected, info_requested, completed, expired
  final String? infoRequestedMessage;
  final String? infoProvidedMessage;
  final String? gatePassId;
  final DateTime createdAt;
  final String? approvedBy;
  final DateTime? approvedAt;
  final String? rejectionReason;

  StudentExitRequest({
    required this.id,
    required this.schoolId,
    required this.studentId,
    required this.studentName,
    required this.classId,
    required this.sectionId,
    required this.reason,
    required this.exitDate,
    required this.exitTime,
    required this.pickupPersonId,
    required this.pickupPersonName,
    required this.emergencyFlag,
    this.medicalDocUrl,
    required this.status,
    this.infoRequestedMessage,
    this.infoProvidedMessage,
    this.gatePassId,
    required this.createdAt,
    this.approvedBy,
    this.approvedAt,
    this.rejectionReason,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'studentId': studentId,
      'studentName': studentName,
      'classId': classId,
      'sectionId': sectionId,
      'reason': reason,
      'exitDate': Timestamp.fromDate(exitDate),
      'exitTime': exitTime,
      'pickupPersonId': pickupPersonId,
      'pickupPersonName': pickupPersonName,
      'emergencyFlag': emergencyFlag,
      'medicalDocUrl': medicalDocUrl,
      'status': status,
      'infoRequestedMessage': infoRequestedMessage,
      'infoProvidedMessage': infoProvidedMessage,
      'gatePassId': gatePassId,
      'createdAt': Timestamp.fromDate(createdAt),
      'approvedBy': approvedBy,
      'approvedAt': approvedAt != null ? Timestamp.fromDate(approvedAt!) : null,
      'rejectionReason': rejectionReason,
    };
  }

  factory StudentExitRequest.fromMap(Map<String, dynamic> map, String docId) {
    return StudentExitRequest(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      reason: map['reason'] ?? '',
      exitDate: (map['exitDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      exitTime: map['exitTime'] ?? '',
      pickupPersonId: map['pickupPersonId'] ?? '',
      pickupPersonName: map['pickupPersonName'] ?? '',
      emergencyFlag: map['emergencyFlag'] ?? false,
      medicalDocUrl: map['medicalDocUrl'],
      status: map['status'] ?? 'pending',
      infoRequestedMessage: map['infoRequestedMessage'],
      infoProvidedMessage: map['infoProvidedMessage'],
      gatePassId: map['gatePassId'],
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      approvedBy: map['approvedBy'],
      approvedAt: (map['approvedAt'] as Timestamp?)?.toDate(),
      rejectionReason: map['rejectionReason'],
    );
  }
}
