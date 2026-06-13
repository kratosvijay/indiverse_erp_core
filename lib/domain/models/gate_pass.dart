import 'package:cloud_firestore/cloud_firestore.dart';

class GatePass {
  final String id; // Format: GP-YYYY-XXXXXX
  final String schoolId;
  final String requestId;
  final String studentId;
  final String studentName;
  final String classId;
  final String sectionId;
  final String qrCodeData;
  final String verificationCode;
  final DateTime expiryTime;
  final String status; // active, used, expired
  final DateTime createdAt;

  GatePass({
    required this.id,
    required this.schoolId,
    required this.requestId,
    required this.studentId,
    required this.studentName,
    required this.classId,
    required this.sectionId,
    required this.qrCodeData,
    required this.verificationCode,
    required this.expiryTime,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'requestId': requestId,
      'studentId': studentId,
      'studentName': studentName,
      'classId': classId,
      'sectionId': sectionId,
      'qrCodeData': qrCodeData,
      'verificationCode': verificationCode,
      'expiryTime': Timestamp.fromDate(expiryTime),
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory GatePass.fromMap(Map<String, dynamic> map, String docId) {
    return GatePass(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      requestId: map['requestId'] ?? '',
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      qrCodeData: map['qrCodeData'] ?? '',
      verificationCode: map['verificationCode'] ?? '',
      expiryTime: (map['expiryTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: map['status'] ?? 'active',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
