import 'package:cloud_firestore/cloud_firestore.dart';

class TeacherAssignment {
  final String id;
  final String schoolId;
  final String teacherId;
  final String teacherName;
  final String subjectId;
  final String subjectName;
  final String classId;
  final String className;
  final String sectionId;
  final String sectionName;
  final String academicYear;
  final String status;
  final String assignedBy;
  final DateTime assignedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  TeacherAssignment({
    required this.id,
    required this.schoolId,
    required this.teacherId,
    required this.teacherName,
    required this.subjectId,
    required this.subjectName,
    required this.classId,
    required this.className,
    required this.sectionId,
    required this.sectionName,
    required this.academicYear,
    required this.status,
    required this.assignedBy,
    required this.assignedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'assignmentId': id,
      'schoolId': schoolId,
      'teacherId': teacherId,
      'teacherName': teacherName,
      'subjectId': subjectId,
      'subjectName': subjectName,
      'classId': classId,
      'className': className,
      'sectionId': sectionId,
      'sectionName': sectionName,
      'academicYear': academicYear,
      'status': status,
      'assignedBy': assignedBy,
      'assignedAt': Timestamp.fromDate(assignedAt),
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  factory TeacherAssignment.fromMap(Map<String, dynamic> map, String docId) {
    return TeacherAssignment(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      teacherId: map['teacherId'] ?? '',
      teacherName: map['teacherName'] ?? '',
      subjectId: map['subjectId'] ?? '',
      subjectName: map['subjectName'] ?? '',
      classId: map['classId'] ?? '',
      className: map['className'] ?? '',
      sectionId: map['sectionId'] ?? '',
      sectionName: map['sectionName'] ?? '',
      academicYear: map['academicYear'] ?? '',
      status: map['status'] ?? 'active',
      assignedBy: map['assignedBy'] ?? '',
      assignedAt: (map['assignedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}

