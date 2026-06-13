import 'package:cloud_firestore/cloud_firestore.dart';

class ClassTeacherNote {
  final String id;
  final String schoolId;
  final String studentId;
  final String studentName;
  final String teacherId;
  final String noteType; // behavior, counselling, observation
  final String content;
  final DateTime createdAt;

  ClassTeacherNote({
    required this.id,
    required this.schoolId,
    required this.studentId,
    required this.studentName,
    required this.teacherId,
    required this.noteType,
    required this.content,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'studentId': studentId,
      'studentName': studentName,
      'teacherId': teacherId,
      'noteType': noteType,
      'content': content,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory ClassTeacherNote.fromMap(Map<String, dynamic> map, String docId) {
    return ClassTeacherNote(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      teacherId: map['teacherId'] ?? '',
      noteType: map['noteType'] ?? '',
      content: map['content'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
