import 'package:cloud_firestore/cloud_firestore.dart';

enum AnnouncementTarget {
  school,
  clazz, // using 'clazz' to avoid clashing with 'class' keyword
  section,
  student;

  String get value {
    switch (this) {
      case AnnouncementTarget.school: return 'school';
      case AnnouncementTarget.clazz: return 'class';
      case AnnouncementTarget.section: return 'section';
      case AnnouncementTarget.student: return 'student';
    }
  }

  static AnnouncementTarget fromValue(String val) {
    return AnnouncementTarget.values.firstWhere(
      (e) => e.value == val,
      orElse: () => AnnouncementTarget.school,
    );
  }
}

class Announcement {
  final String id;
  final String schoolId;
  final String title;
  final String content;
  final AnnouncementTarget targetType;
  final String targetId; // Empty if targetType is school, classId if class, etc.
  final String senderId; // Teacher/Principal UID
  final DateTime createdAt;

  Announcement({
    required this.id,
    required this.schoolId,
    required this.title,
    required this.content,
    required this.targetType,
    required this.targetId,
    required this.senderId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'title': title,
      'content': content,
      'targetType': targetType.value,
      'targetId': targetId,
      'senderId': senderId,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory Announcement.fromMap(Map<String, dynamic> map, String docId) {
    return Announcement(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      title: map['title'] ?? '',
      content: map['content'] ?? '',
      targetType: AnnouncementTarget.fromValue(map['targetType'] ?? ''),
      targetId: map['targetId'] ?? '',
      senderId: map['senderId'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
