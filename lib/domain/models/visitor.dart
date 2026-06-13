import 'package:cloud_firestore/cloud_firestore.dart';

class Visitor {
  final String id;
  final String schoolId;
  final String name;
  final String phone;
  final String purpose;
  final String hostId; // Reference to users.id (with role='teacher' or staff)
  final String photoUrl;
  final DateTime entryTime;
  final DateTime? exitTime;
  final String gateKeeperId;

  Visitor({
    required this.id,
    required this.schoolId,
    required this.name,
    required this.phone,
    required this.purpose,
    required this.hostId,
    required this.photoUrl,
    required this.entryTime,
    this.exitTime,
    required this.gateKeeperId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'name': name,
      'phone': phone,
      'purpose': purpose,
      'hostId': hostId,
      'photoUrl': photoUrl,
      'entryTime': Timestamp.fromDate(entryTime),
      'exitTime': exitTime != null ? Timestamp.fromDate(exitTime!) : null,
      'gateKeeperId': gateKeeperId,
    };
  }

  factory Visitor.fromMap(Map<String, dynamic> map, String docId) {
    return Visitor(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      purpose: map['purpose'] ?? '',
      hostId: map['hostId'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      entryTime: (map['entryTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      exitTime: (map['exitTime'] as Timestamp?)?.toDate(),
      gateKeeperId: map['gateKeeperId'] ?? '',
    );
  }
}
