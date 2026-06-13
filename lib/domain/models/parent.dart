import 'package:cloud_firestore/cloud_firestore.dart';

/// Link between a parent and a student across any branch/organization.
class StudentLink {
  final String studentId;
  final String studentName;
  final String organizationId;
  final String organizationName;
  final String branchId;
  final String branchName;
  final String institutionType; // school | college | university
  final String admissionNumber;
  final String departmentName;
  final String batchName;

  StudentLink({
    required this.studentId,
    required this.studentName,
    required this.organizationId,
    this.organizationName = '',
    required this.branchId,
    this.branchName = '',
    this.institutionType = 'school',
    this.admissionNumber = '',
    this.departmentName = '',
    this.batchName = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'studentId': studentId,
      'studentName': studentName,
      'organizationId': organizationId,
      'organizationName': organizationName,
      'branchId': branchId,
      'branchName': branchName,
      'institutionType': institutionType,
      'admissionNumber': admissionNumber,
      'departmentName': departmentName,
      'batchName': batchName,
    };
  }

  factory StudentLink.fromMap(Map<String, dynamic> map) {
    return StudentLink(
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      organizationId: map['organizationId'] ?? map['schoolId'] ?? '',
      organizationName: map['organizationName'] ?? '',
      branchId: map['branchId'] ?? map['schoolId'] ?? '',
      branchName: map['branchName'] ?? '',
      institutionType: map['institutionType'] ?? 'school',
      admissionNumber: map['admissionNumber'] ?? '',
      departmentName: map['departmentName'] ?? '',
      batchName: map['batchName'] ?? '',
    );
  }
}

/// Parent / Guardian model.
/// A single parent can manage multiple students across different branches
/// and institution types (school, college, university).
class Parent {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String relation; // Father | Mother | Guardian
  final List<StudentLink> linkedStudents; // Multi-branch student links
  final String parentCode; // Unique parent code for OTP login
  final DateTime createdAt;
  final bool isActive;

  Parent({
    required this.id,
    required this.name,
    required this.phone,
    this.email = '',
    this.relation = 'Guardian',
    this.linkedStudents = const [],
    required this.parentCode,
    required this.createdAt,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'relation': relation,
      'linkedStudents': linkedStudents.map((s) => s.toMap()).toList(),
      'parentCode': parentCode,
      'createdAt': Timestamp.fromDate(createdAt),
      'isActive': isActive,
    };
  }

  factory Parent.fromMap(Map<String, dynamic> map, String docId) {
    return Parent(
      id: docId,
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      relation: map['relation'] ?? 'Guardian',
      linkedStudents: (map['linkedStudents'] as List<dynamic>?)
          ?.map((e) => StudentLink.fromMap(e as Map<String, dynamic>))
          .toList() ?? [],
      parentCode: map['parentCode'] ?? map['uniqueId'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isActive: map['isActive'] ?? true,
    );
  }
}
