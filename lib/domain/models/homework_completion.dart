import 'package:cloud_firestore/cloud_firestore.dart';

class HomeworkCompletion {
  final String id; // Format: studentId_homeworkId
  final String schoolId;
  final String homeworkId;
  final String studentId;
  final String status; // completed, partially_completed, not_completed
  final DateTime completionTime;
  final String updatedBy;
  final String remarks;
  final String parentNotes; // parent notes/questions

  HomeworkCompletion({
    required this.id,
    required this.schoolId,
    required this.homeworkId,
    required this.studentId,
    required this.status,
    required this.completionTime,
    required this.updatedBy,
    required this.remarks,
    required this.parentNotes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'homeworkId': homeworkId,
      'studentId': studentId,
      'status': status,
      'completionTime': Timestamp.fromDate(completionTime),
      'updatedBy': updatedBy,
      'remarks': remarks,
      'parentNotes': parentNotes,
    };
  }

  factory HomeworkCompletion.fromMap(Map<String, dynamic> map, String docId) {
    return HomeworkCompletion(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      homeworkId: map['homeworkId'] ?? '',
      studentId: map['studentId'] ?? '',
      status: map['status'] ?? 'not_completed',
      completionTime: (map['completionTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedBy: map['updatedBy'] ?? '',
      remarks: map['remarks'] ?? '',
      parentNotes: map['parentNotes'] ?? '',
    );
  }
}
