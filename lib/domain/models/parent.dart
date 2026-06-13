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
  final String name;                      // Primary guardian name (relation determines who)
  final String phone;                     // Primary contact phone
  final String email;
  final String relation;                  // Father | Mother | Guardian
  final List<StudentLink> linkedStudents; // Multi-branch student links
  final String parentCode;                // Unique parent code for OTP login
  final DateTime createdAt;
  final bool isActive;

  // Compatibility fields for legacy school ERP
  final String fatherName;
  final String motherName;
  final String primaryPhone;
  final List<String> studentIds;
  final String schoolId;

  Parent({
    required this.id,
    String? name,
    String? phone,
    this.email = '',
    this.relation = 'Guardian',
    this.linkedStudents = const [],
    required this.parentCode,
    DateTime? createdAt,
    this.isActive = true,
    String? fatherName,
    String? motherName,
    String? primaryPhone,
    List<String>? studentIds,
    String? schoolId,
  }) : 
    this.createdAt = createdAt ?? DateTime.now(),
    this.fatherName = fatherName ?? (relation.toLowerCase() == 'father' ? (name ?? '') : ''),
    this.motherName = motherName ?? (relation.toLowerCase() == 'mother' ? (name ?? '') : ''),
    this.primaryPhone = primaryPhone ?? phone ?? '',
    this.name = name ?? fatherName ?? motherName ?? '',
    this.phone = phone ?? primaryPhone ?? '',
    this.studentIds = studentIds ?? linkedStudents.map((s) => s.studentId).toList(),
    this.schoolId = schoolId ?? (linkedStudents.isNotEmpty ? linkedStudents.first.branchId : '');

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
      'fatherName': fatherName,
      'motherName': motherName,
      'primaryPhone': primaryPhone,
      'studentIds': studentIds,
      'schoolId': schoolId,
    };
  }

  factory Parent.fromMap(Map<String, dynamic> map, String docId) {
    final linked = (map['linkedStudents'] as List<dynamic>?)
        ?.map((e) => StudentLink.fromMap(e as Map<String, dynamic>))
        .toList();
    final legacyIds = List<String>.from(map['studentIds'] ?? []);
    final schoolId = map['schoolId'] ?? '';
    final studentLinks = linked ?? legacyIds.map((id) => StudentLink(
      studentId: id,
      studentName: 'Student',
      organizationId: schoolId,
      branchId: schoolId,
    )).toList();

    return Parent(
      id: docId,
      name: map['name'],
      phone: map['phone'],
      email: map['email'] ?? '',
      relation: map['relation'] ?? 'Guardian',
      linkedStudents: studentLinks,
      parentCode: map['parentCode'] ?? map['uniqueId'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isActive: map['isActive'] ?? true,
      fatherName: map['fatherName'],
      motherName: map['motherName'],
      primaryPhone: map['primaryPhone'],
      studentIds: legacyIds,
      schoolId: schoolId,
    );
  }
}
