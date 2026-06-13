import 'package:cloud_firestore/cloud_firestore.dart';

class HomeworkAssignment {
  final String id; // Format: studentId_homeworkId
  final String schoolId;
  final String homeworkId;
  final String studentId;
  final String studentName;
  final String classId;
  final String sectionId;
  final String subjectName;
  final String title;
  final DateTime dueDate;
  final String status; // pending, completed, partially_completed, overdue

  HomeworkAssignment({
    required this.id,
    required this.schoolId,
    required this.homeworkId,
    required this.studentId,
    required this.studentName,
    required this.classId,
    required this.sectionId,
    required this.subjectName,
    required this.title,
    required this.dueDate,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'homeworkId': homeworkId,
      'studentId': studentId,
      'studentName': studentName,
      'classId': classId,
      'sectionId': sectionId,
      'subjectName': subjectName,
      'title': title,
      'dueDate': Timestamp.fromDate(dueDate),
      'status': status,
    };
  }

  factory HomeworkAssignment.fromMap(Map<String, dynamic> map, String docId) {
    return HomeworkAssignment(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      homeworkId: map['homeworkId'] ?? '',
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      subjectName: map['subjectName'] ?? '',
      title: map['title'] ?? '',
      dueDate: (map['dueDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: map['status'] ?? 'pending',
    );
  }
}
