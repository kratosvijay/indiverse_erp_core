import 'package:cloud_firestore/cloud_firestore.dart';

class ClassTeacherAssignment {
  final String assignmentId;
  final String schoolId;
  final String teacherId;
  final String teacherName;
  final String classId;
  final String className;
  final String sectionId;
  final String sectionName;
  final String academicYear;
  final String assignedBy;
  final DateTime assignedAt;
  final String status;

  ClassTeacherAssignment({
    required this.assignmentId,
    required this.schoolId,
    required this.teacherId,
    required this.teacherName,
    required this.classId,
    required this.className,
    required this.sectionId,
    required this.sectionName,
    required this.academicYear,
    required this.assignedBy,
    required this.assignedAt,
    this.status = 'active',
  });

  Map<String, dynamic> toMap() {
    return {
      'assignmentId': assignmentId,
      'schoolId': schoolId,
      'teacherId': teacherId,
      'teacherName': teacherName,
      'classId': classId,
      'className': className,
      'sectionId': sectionId,
      'sectionName': sectionName,
      'academicYear': academicYear,
      'assignedBy': assignedBy,
      'assignedAt': Timestamp.fromDate(assignedAt),
      'status': status,
    };
  }

  factory ClassTeacherAssignment.fromMap(Map<String, dynamic> map, String docId) {
    return ClassTeacherAssignment(
      assignmentId: docId,
      schoolId: map['schoolId'] ?? '',
      teacherId: map['teacherId'] ?? '',
      teacherName: map['teacherName'] ?? '',
      classId: map['classId'] ?? '',
      className: map['className'] ?? '',
      sectionId: map['sectionId'] ?? '',
      sectionName: map['sectionName'] ?? '',
      academicYear: map['academicYear'] ?? '',
      assignedBy: map['assignedBy'] ?? '',
      assignedAt: (map['assignedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: map['status'] ?? 'active',
    );
  }
}
