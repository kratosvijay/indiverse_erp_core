import 'package:cloud_firestore/cloud_firestore.dart';

enum ReactionType {
  like,
  love,
  celebrate,
  support,
  wow;

  String get value {
    switch (this) {
      case ReactionType.like: return 'like';
      case ReactionType.love: return 'love';
      case ReactionType.celebrate: return 'celebrate';
      case ReactionType.support: return 'support';
      case ReactionType.wow: return 'wow';
    }
  }

  static ReactionType fromValue(String val) {
    return ReactionType.values.firstWhere(
      (e) => e.value == val,
      orElse: () => ReactionType.like,
    );
  }
}

class SocialLike {
  final String id; // Typically "${postId}_${userId}"
  final String postId;
  final String userId;
  final String schoolId;
  final DateTime createdAt;

  SocialLike({
    required this.id,
    required this.postId,
    required this.userId,
    required this.schoolId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'postId': postId,
      'userId': userId,
      'schoolId': schoolId,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory SocialLike.fromMap(Map<String, dynamic> map, String docId) {
    return SocialLike(
      id: docId,
      postId: map['postId'] ?? '',
      userId: map['userId'] ?? '',
      schoolId: map['schoolId'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}

class SocialReaction {
  final String id; // Typically "${postId}_${userId}"
  final String postId;
  final String userId;
  final String schoolId;
  final ReactionType reactionType;
  final DateTime createdAt;

  SocialReaction({
    required this.id,
    required this.postId,
    required this.userId,
    required this.schoolId,
    required this.reactionType,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'postId': postId,
      'userId': userId,
      'schoolId': schoolId,
      'reactionType': reactionType.value,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory SocialReaction.fromMap(Map<String, dynamic> map, String docId) {
    return SocialReaction(
      id: docId,
      postId: map['postId'] ?? '',
      userId: map['userId'] ?? '',
      schoolId: map['schoolId'] ?? '',
      reactionType: ReactionType.fromValue(map['reactionType'] ?? ''),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
