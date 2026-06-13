import 'package:cloud_firestore/cloud_firestore.dart';

class ClassTeacherAnnouncement {
  final String id;
  final String schoolId;
  final String classId;
  final String sectionId;
  final String title;
  final String content;
  final String type; // homework, exam, notice
  final String sentBy;
  final DateTime sentAt;

  ClassTeacherAnnouncement({
    required this.id,
    required this.schoolId,
    required this.classId,
    required this.sectionId,
    required this.title,
    required this.content,
    required this.type,
    required this.sentBy,
    required this.sentAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'classId': classId,
      'sectionId': sectionId,
      'title': title,
      'content': content,
      'type': type,
      'sentBy': sentBy,
      'sentAt': Timestamp.fromDate(sentAt),
    };
  }

  factory ClassTeacherAnnouncement.fromMap(Map<String, dynamic> map, String docId) {
    return ClassTeacherAnnouncement(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      title: map['title'] ?? '',
      content: map['content'] ?? '',
      type: map['type'] ?? '',
      sentBy: map['sentBy'] ?? '',
      sentAt: (map['sentAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
