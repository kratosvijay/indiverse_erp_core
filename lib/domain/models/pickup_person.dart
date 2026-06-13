import 'package:cloud_firestore/cloud_firestore.dart';

class PickupPerson {
  final String id;
  final String schoolId;
  final String parentId;
  final String name;
  final String relation;
  final String mobileNumber;
  final String photoUrl;
  final String idProofUrl;
  final String status; // approved, pending, rejected
  final DateTime createdAt;

  PickupPerson({
    required this.id,
    required this.schoolId,
    required this.parentId,
    required this.name,
    required this.relation,
    required this.mobileNumber,
    required this.photoUrl,
    required this.idProofUrl,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'parentId': parentId,
      'name': name,
      'relation': relation,
      'mobileNumber': mobileNumber,
      'photoUrl': photoUrl,
      'idProofUrl': idProofUrl,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory PickupPerson.fromMap(Map<String, dynamic> map, String docId) {
    return PickupPerson(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      parentId: map['parentId'] ?? '',
      name: map['name'] ?? '',
      relation: map['relation'] ?? '',
      mobileNumber: map['mobileNumber'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      idProofUrl: map['idProofUrl'] ?? '',
      status: map['status'] ?? 'pending',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
