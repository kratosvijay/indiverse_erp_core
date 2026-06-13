import 'package:cloud_firestore/cloud_firestore.dart';

class VisitorEntry {
  final String id;
  final String schoolId;
  final String name;
  final String phone;
  final String purpose;
  final String? studentExitRequestId;
  final DateTime entryTime;
  final DateTime? exitTime;
  final String recordedBy;

  VisitorEntry({
    required this.id,
    required this.schoolId,
    required this.name,
    required this.phone,
    required this.purpose,
    this.studentExitRequestId,
    required this.entryTime,
    this.exitTime,
    required this.recordedBy,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'name': name,
      'phone': phone,
      'purpose': purpose,
      'studentExitRequestId': studentExitRequestId,
      'entryTime': Timestamp.fromDate(entryTime),
      'exitTime': exitTime != null ? Timestamp.fromDate(exitTime!) : null,
      'recordedBy': recordedBy,
    };
  }

  factory VisitorEntry.fromMap(Map<String, dynamic> map, String docId) {
    return VisitorEntry(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      purpose: map['purpose'] ?? '',
      studentExitRequestId: map['studentExitRequestId'],
      entryTime: (map['entryTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      exitTime: (map['exitTime'] as Timestamp?)?.toDate(),
      recordedBy: map['recordedBy'] ?? '',
    );
  }
}
