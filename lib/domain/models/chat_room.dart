import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRoom {
  final String id; // format: "parentUid_teacherUid"
  final String schoolId;
  final String parentUid;
  final String teacherUid;
  final String parentName;
  final String teacherName;
  final String lastMessage;
  final DateTime lastMessageTime;

  ChatRoom({
    required this.id,
    required this.schoolId,
    required this.parentUid,
    required this.teacherUid,
    required this.parentName,
    required this.teacherName,
    required this.lastMessage,
    required this.lastMessageTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'parentUid': parentUid,
      'teacherUid': teacherUid,
      'parentName': parentName,
      'teacherName': teacherName,
      'lastMessage': lastMessage,
      'lastMessageTime': Timestamp.fromDate(lastMessageTime),
    };
  }

  factory ChatRoom.fromMap(Map<String, dynamic> map, String docId) {
    return ChatRoom(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      parentUid: map['parentUid'] ?? '',
      teacherUid: map['teacherUid'] ?? '',
      parentName: map['parentName'] ?? '',
      teacherName: map['teacherName'] ?? '',
      lastMessage: map['lastMessage'] ?? '',
      lastMessageTime: (map['lastMessageTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
