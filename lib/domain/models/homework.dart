import 'package:cloud_firestore/cloud_firestore.dart';

class Homework {
  final String id;
  final String schoolId;
  final String classId;
  final String sectionId;
  final String subjectId;
  final String teacherId;
  final String teacherName;
  final String title;
  final String description;
  final String instructions;
  final String priority; // low, medium, high
  final String homeworkType; // Written Work, Project Work, Reading Assignment, Practical Assignment, Activity, Revision Work
  final List<Map<String, dynamic>> attachments; // e.g., { 'type': 'pdf' | 'image', 'url': '...', 'name': '...' }
  final DateTime assignedDate;
  final DateTime dueDate;
  final DateTime createdAt;

  Homework({
    required this.id,
    required this.schoolId,
    required this.classId,
    required this.sectionId,
    required this.subjectId,
    required this.teacherId,
    required this.teacherName,
    required this.title,
    required this.description,
    required this.instructions,
    required this.priority,
    required this.homeworkType,
    required this.attachments,
    required this.assignedDate,
    required this.dueDate,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'classId': classId,
      'sectionId': sectionId,
      'subjectId': subjectId,
      'teacherId': teacherId,
      'teacherName': teacherName,
      'title': title,
      'description': description,
      'instructions': instructions,
      'priority': priority,
      'homeworkType': homeworkType,
      'attachments': attachments,
      'assignedDate': Timestamp.fromDate(assignedDate),
      'dueDate': Timestamp.fromDate(dueDate),
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory Homework.fromMap(Map<String, dynamic> map, String docId) {
    return Homework(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      subjectId: map['subjectId'] ?? '',
      teacherId: map['teacherId'] ?? '',
      teacherName: map['teacherName'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      instructions: map['instructions'] ?? '',
      priority: map['priority'] ?? 'medium',
      homeworkType: map['homeworkType'] ?? 'Written Work',
      attachments: List<Map<String, dynamic>>.from(
        (map['attachments'] as List?)?.map((e) => Map<String, dynamic>.from(e)) ?? [],
      ),
      assignedDate: (map['assignedDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      dueDate: (map['dueDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
