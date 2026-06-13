import 'package:cloud_firestore/cloud_firestore.dart';

class SocialComment {
  final String id;
  final String postId;
  final String schoolId;
  final String? parentId; // Links to parent comment if it is a reply
  final String authorId;
  final String authorName;
  final String authorRole;
  final String authorImageUrl;
  final String content;
  final DateTime createdAt;
  final int likeCount;

  SocialComment({
    required this.id,
    required this.postId,
    required this.schoolId,
    this.parentId,
    required this.authorId,
    required this.authorName,
    required this.authorRole,
    required this.authorImageUrl,
    required this.content,
    required this.createdAt,
    this.likeCount = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'postId': postId,
      'schoolId': schoolId,
      'parentId': parentId,
      'authorId': authorId,
      'authorName': authorName,
      'authorRole': authorRole,
      'authorImageUrl': authorImageUrl,
      'content': content,
      'createdAt': Timestamp.fromDate(createdAt),
      'likeCount': likeCount,
    };
  }

  factory SocialComment.fromMap(Map<String, dynamic> map, String docId) {
    return SocialComment(
      id: docId,
      postId: map['postId'] ?? '',
      schoolId: map['schoolId'] ?? '',
      parentId: map['parentId'],
      authorId: map['authorId'] ?? '',
      authorName: map['authorName'] ?? '',
      authorRole: map['authorRole'] ?? '',
      authorImageUrl: map['authorImageUrl'] ?? '',
      content: map['content'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      likeCount: map['likeCount'] ?? 0,
    );
  }
}
