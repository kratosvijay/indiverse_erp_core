import 'package:cloud_firestore/cloud_firestore.dart';

class GateVerification {
  final String id;
  final String schoolId;
  final String gatePassId;
  final String verificationMethod; // qr_scan, manual_otp, photo_verify
  final String verifiedBy;
  final DateTime verifiedAt;
  final String status; // success, failed

  GateVerification({
    required this.id,
    required this.schoolId,
    required this.gatePassId,
    required this.verificationMethod,
    required this.verifiedBy,
    required this.verifiedAt,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'gatePassId': gatePassId,
      'verificationMethod': verificationMethod,
      'verifiedBy': verifiedBy,
      'verifiedAt': Timestamp.fromDate(verifiedAt),
      'status': status,
    };
  }

  factory GateVerification.fromMap(Map<String, dynamic> map, String docId) {
    return GateVerification(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      gatePassId: map['gatePassId'] ?? '',
      verificationMethod: map['verificationMethod'] ?? '',
      verifiedBy: map['verifiedBy'] ?? '',
      verifiedAt: (map['verifiedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: map['status'] ?? 'success',
    );
  }
}
