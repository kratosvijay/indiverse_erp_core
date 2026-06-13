import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  final String id;
  final String schoolId;
  final String userId; // Target user's UID
  final String title;
  final String body;
  final DateTime sentAt;
  final bool isRead;

  NotificationModel({
    required this.id,
    required this.schoolId,
    required this.userId,
    required this.title,
    required this.body,
    required this.sentAt,
    this.isRead = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'userId': userId,
      'title': title,
      'body': body,
      'sentAt': Timestamp.fromDate(sentAt),
      'isRead': isRead,
    };
  }

  factory NotificationModel.fromMap(Map<String, dynamic> map, String docId) {
    return NotificationModel(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      body: map['body'] ?? '',
      sentAt: (map['sentAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isRead: map['isRead'] ?? false,
    );
  }
}
