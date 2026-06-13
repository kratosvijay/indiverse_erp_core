import 'package:cloud_firestore/cloud_firestore.dart';

enum PostCategory {
  announcement,
  event,
  achievement,
  sports,
  academic,
  cultural,
  holiday,
  emergency,
  general;

  String get value {
    switch (this) {
      case PostCategory.announcement: return 'announcement';
      case PostCategory.event: return 'event';
      case PostCategory.achievement: return 'achievement';
      case PostCategory.sports: return 'sports';
      case PostCategory.academic: return 'academic';
      case PostCategory.cultural: return 'cultural';
      case PostCategory.holiday: return 'holiday';
      case PostCategory.emergency: return 'emergency';
      case PostCategory.general: return 'general';
    }
  }

  static PostCategory fromValue(String val) {
    return PostCategory.values.firstWhere(
      (e) => e.value == val,
      orElse: () => PostCategory.general,
    );
  }
}

enum PostVisibility {
  entireSchool,
  specificClass,
  specificSection,
  specificStudentGroup;

  String get value {
    switch (this) {
      case PostVisibility.entireSchool: return 'entire_school';
      case PostVisibility.specificClass: return 'class';
      case PostVisibility.specificSection: return 'section';
      case PostVisibility.specificStudentGroup: return 'student_group';
    }
  }

  static PostVisibility fromValue(String val) {
    return PostVisibility.values.firstWhere(
      (e) => e.value == val,
      orElse: () => PostVisibility.entireSchool,
    );
  }
}

class SocialPost {
  final String id;
  final String schoolId;
  final String title;
  final String caption;
  final List<String> images;
  final List<String> videos;
  final List<Map<String, dynamic>> attachments; // List of { 'name': String, 'url': String, 'type': String }
  final PostCategory category;
  final DateTime publishDate;
  final PostVisibility visibility;
  final String? visibilityTargetId;
  final String authorId;
  final String authorName;
  final String authorRole;
  final String authorImageUrl;
  final DateTime createdAt;
  final bool isPinned;
  final bool isCommentsDisabled;
  final bool isLocked;
  final bool isHidden;
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final Map<String, dynamic>? eventDetails; // { 'banner': String, 'date': Timestamp, 'location': String, 'gallery': List<String> }
  final Map<String, dynamic>? achievementDetails; // { 'type': String, 'taggedStudents': List<String>, 'banner': String }
  final String? facebookPostUrl;
  final String? instagramPostUrl;

  SocialPost({
    required this.id,
    required this.schoolId,
    required this.title,
    required this.caption,
    required this.images,
    required this.videos,
    required this.attachments,
    required this.category,
    required this.publishDate,
    required this.visibility,
    this.visibilityTargetId,
    required this.authorId,
    required this.authorName,
    required this.authorRole,
    required this.authorImageUrl,
    required this.createdAt,
    this.isPinned = false,
    this.isCommentsDisabled = false,
    this.isLocked = false,
    this.isHidden = false,
    this.likeCount = 0,
    this.commentCount = 0,
    this.shareCount = 0,
    this.eventDetails,
    this.achievementDetails,
    this.facebookPostUrl,
    this.instagramPostUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'title': title,
      'caption': caption,
      'images': images,
      'videos': videos,
      'attachments': attachments,
      'category': category.value,
      'publishDate': Timestamp.fromDate(publishDate),
      'visibility': visibility.value,
      'visibilityTargetId': visibilityTargetId,
      'authorId': authorId,
      'authorName': authorName,
      'authorRole': authorRole,
      'authorImageUrl': authorImageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
      'isPinned': isPinned,
      'isCommentsDisabled': isCommentsDisabled,
      'isLocked': isLocked,
      'isHidden': isHidden,
      'likeCount': likeCount,
      'commentCount': commentCount,
      'shareCount': shareCount,
      'eventDetails': eventDetails,
      'achievementDetails': achievementDetails,
      'facebookPostUrl': facebookPostUrl,
      'instagramPostUrl': instagramPostUrl,
    };
  }

  factory SocialPost.fromMap(Map<String, dynamic> map, String docId) {
    return SocialPost(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      title: map['title'] ?? '',
      caption: map['caption'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      videos: List<String>.from(map['videos'] ?? []),
      attachments: List<Map<String, dynamic>>.from(
        (map['attachments'] as List?)?.map((e) => Map<String, dynamic>.from(e)) ?? [],
      ),
      category: PostCategory.fromValue(map['category'] ?? ''),
      publishDate: (map['publishDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      visibility: PostVisibility.fromValue(map['visibility'] ?? ''),
      visibilityTargetId: map['visibilityTargetId'],
      authorId: map['authorId'] ?? '',
      authorName: map['authorName'] ?? '',
      authorRole: map['authorRole'] ?? '',
      authorImageUrl: map['authorImageUrl'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isPinned: map['isPinned'] ?? false,
      isCommentsDisabled: map['isCommentsDisabled'] ?? false,
      isLocked: map['isLocked'] ?? false,
      isHidden: map['isHidden'] ?? false,
      likeCount: map['likeCount'] ?? 0,
      commentCount: map['commentCount'] ?? 0,
      shareCount: map['shareCount'] ?? 0,
      eventDetails: map['eventDetails'] != null ? Map<String, dynamic>.from(map['eventDetails']) : null,
      achievementDetails: map['achievementDetails'] != null ? Map<String, dynamic>.from(map['achievementDetails']) : null,
      facebookPostUrl: map['facebookPostUrl'],
      instagramPostUrl: map['instagramPostUrl'],
    );
  }

  SocialPost copyWith({
    bool? isPinned,
    bool? isCommentsDisabled,
    bool? isLocked,
    bool? isHidden,
    int? likeCount,
    int? commentCount,
    int? shareCount,
  }) {
    return SocialPost(
      id: id,
      schoolId: schoolId,
      title: title,
      caption: caption,
      images: images,
      videos: videos,
      attachments: attachments,
      category: category,
      publishDate: publishDate,
      visibility: visibility,
      visibilityTargetId: visibilityTargetId,
      authorId: authorId,
      authorName: authorName,
      authorRole: authorRole,
      authorImageUrl: authorImageUrl,
      createdAt: createdAt,
      isPinned: isPinned ?? this.isPinned,
      isCommentsDisabled: isCommentsDisabled ?? this.isCommentsDisabled,
      isLocked: isLocked ?? this.isLocked,
      isHidden: isHidden ?? this.isHidden,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      shareCount: shareCount ?? this.shareCount,
      eventDetails: eventDetails,
      achievementDetails: achievementDetails,
      facebookPostUrl: facebookPostUrl,
      instagramPostUrl: instagramPostUrl,
    );
  }
}
