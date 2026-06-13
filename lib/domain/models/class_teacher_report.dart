import 'package:cloud_firestore/cloud_firestore.dart';

class ClassTeacherReport {
  final String id;
  final String schoolId;
  final String classId;
  final String sectionId;
  final String reportType; // attendance, performance, progress, summary
  final String title;
  final Map<String, dynamic> content;
  final String createdBy;
  final DateTime createdAt;

  ClassTeacherReport({
    required this.id,
    required this.schoolId,
    required this.classId,
    required this.sectionId,
    required this.reportType,
    required this.title,
    required this.content,
    required this.createdBy,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'classId': classId,
      'sectionId': sectionId,
      'reportType': reportType,
      'title': title,
      'content': content,
      'createdBy': createdBy,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory ClassTeacherReport.fromMap(Map<String, dynamic> map, String docId) {
    return ClassTeacherReport(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      reportType: map['reportType'] ?? '',
      title: map['title'] ?? '',
      content: Map<String, dynamic>.from(map['content'] ?? {}),
      createdBy: map['createdBy'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
