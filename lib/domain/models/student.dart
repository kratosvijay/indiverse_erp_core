import 'package:cloud_firestore/cloud_firestore.dart';

/// Student entity for Indiverse ERP.
/// Belongs to an Organization → Branch.
/// Student ID format: ORG-BRANCH-YEAR-SEQUENCE (e.g., IND-CBSE-2026-0001)
class Student {
  final String id;
  final String organizationId;    // Parent organization
  final String branchId;          // Specific branch
  final String admissionNumber;   // Unique within branch: ORG-BRANCH-YEAR-SEQ
  final String registerNumber;    // University/Board registration number (optional)
  final String name;
  final String gender;
  final DateTime dob;
  final String bloodGroup;

  // Academic classification
  final String departmentId;      // Department / Class
  final String batchId;           // Batch / Section
  final String semesterId;        // Semester (college/university only)
  final String academicYear;      // e.g., "2025-2026"

  // Academic performance (college/university)
  final double gpa;               // Current semester GPA
  final double cgpa;              // Cumulative GPA
  final int creditsEarned;        // Total credits completed
  final int creditsRequired;      // Total credits needed for degree

  // Parent/guardian links
  final String parentId;          // Primary parent UID
  final List<String> parentIds;   // All linked parent UIDs (supports multiple)

  // Profile
  final String profileImageUrl;
  final Map<String, dynamic> medicalInfo;
  final List<Map<String, dynamic>> documents;
  final List<Map<String, dynamic>> timeline;
  final bool isActive;
  final DateTime createdAt;

  Student({
    required this.id,
    String? organizationId,
    String? branchId,
    String? schoolId, // legacy compatibility
    required this.admissionNumber,
    this.registerNumber = '',
    required this.name,
    required this.gender,
    required this.dob,
    required this.bloodGroup,
    String? departmentId,
    String? batchId,
    String? classId, // legacy compatibility
    String? sectionId, // legacy compatibility
    this.semesterId = '',
    this.academicYear = '',
    this.gpa = 0.0,
    this.cgpa = 0.0,
    this.creditsEarned = 0,
    this.creditsRequired = 0,
    required this.parentId,
    this.parentIds = const [],
    this.profileImageUrl = '',
    this.medicalInfo = const {},
    this.documents = const [],
    this.timeline = const [],
    this.isActive = true,
    DateTime? createdAt,
  }) : 
    this.organizationId = organizationId ?? schoolId ?? '',
    this.branchId = branchId ?? schoolId ?? '',
    this.departmentId = departmentId ?? classId ?? '',
    this.batchId = batchId ?? sectionId ?? '',
    this.createdAt = createdAt ?? DateTime.now();

  // Compatibility getters for legacy codebase
  String get schoolId => branchId;
  String get classId => departmentId;
  String get sectionId => batchId;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'organizationId': organizationId,
      'branchId': branchId,
      'admissionNumber': admissionNumber,
      'registerNumber': registerNumber,
      'name': name,
      'gender': gender,
      'dob': Timestamp.fromDate(dob),
      'bloodGroup': bloodGroup,
      'departmentId': departmentId,
      'batchId': batchId,
      'semesterId': semesterId,
      'academicYear': academicYear,
      'gpa': gpa,
      'cgpa': cgpa,
      'creditsEarned': creditsEarned,
      'creditsRequired': creditsRequired,
      'parentId': parentId,
      'parentIds': parentIds,
      'profileImageUrl': profileImageUrl,
      'medicalInfo': medicalInfo,
      'documents': documents,
      'timeline': timeline,
      'isActive': isActive,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory Student.fromMap(Map<String, dynamic> map, String docId) {
    return Student(
      id: docId,
      organizationId: map['organizationId'] ?? map['schoolId'] ?? map['collegeId'] ?? '',
      branchId: map['branchId'] ?? map['schoolId'] ?? '',
      admissionNumber: map['admissionNumber'] ?? '',
      registerNumber: map['registerNumber'] ?? '',
      name: map['name'] ?? '',
      gender: map['gender'] ?? '',
      dob: (map['dob'] as Timestamp?)?.toDate() ?? DateTime.now(),
      bloodGroup: map['bloodGroup'] ?? '',
      departmentId: map['departmentId'] ?? map['classId'] ?? '',
      batchId: map['batchId'] ?? map['sectionId'] ?? '',
      semesterId: map['semesterId'] ?? '',
      academicYear: map['academicYear'] ?? '',
      gpa: (map['gpa'] ?? 0).toDouble(),
      cgpa: (map['cgpa'] ?? 0).toDouble(),
      creditsEarned: map['creditsEarned'] ?? 0,
      creditsRequired: map['creditsRequired'] ?? 0,
      parentId: map['parentId'] ?? '',
      parentIds: List<String>.from(map['parentIds'] ?? []),
      profileImageUrl: map['profileImageUrl'] ?? '',
      medicalInfo: Map<String, dynamic>.from(map['medicalInfo'] ?? {}),
      documents: List<Map<String, dynamic>>.from(
        (map['documents'] as List?)?.map((e) => Map<String, dynamic>.from(e)) ?? [],
      ),
      timeline: List<Map<String, dynamic>>.from(
        (map['timeline'] as List?)?.map((e) => Map<String, dynamic>.from(e)) ?? [],
      ),
      isActive: map['isActive'] ?? true,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  /// Generate student admission number: ORG-BRANCH-YEAR-SEQUENCE
  static String generateAdmissionNumber({
    required String orgCode,
    required String branchCode,
    required int year,
    required int sequence,
  }) {
    final seq = sequence.toString().padLeft(4, '0');
    return '$orgCode-$branchCode-$year-$seq';
  }
}
