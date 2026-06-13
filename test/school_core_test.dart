import 'package:flutter_test/flutter_test.dart';
import 'package:indiverse_core/indiverse_core.dart';

void main() {
  test('School model serialization and deserialization test', () {
    final now = DateTime.now();
    final school = School(
      id: 'test_school_123',
      name: 'St. Mary School',
      address: '123 Main St, New York',
      phone: '555-0199',
      email: 'stmary@example.com',
      isActive: true,
      createdAt: now,
    );

    final map = school.toMap();
    expect(map['id'], 'test_school_123');
    expect(map['name'], 'St. Mary School');
    expect(map['isActive'], true);

    // Reconstruct
    final parsed = School.fromMap(map, 'test_school_123');
    expect(parsed.id, 'test_school_123');
    expect(parsed.name, 'St. Mary School');
    expect(parsed.address, '123 Main St, New York');
  });

  group('Social Feed Models Test', () {
    final now = DateTime.now();

    test('SocialPost Serialization & Deserialization', () {
      final post = SocialPost(
        id: 'post_123',
        schoolId: 'school_abc',
        title: 'Science Fair',
        caption: 'Join the annual fair',
        images: ['img1.png'],
        videos: ['vid1.mp4'],
        attachments: [
          {'name': 'Rules.pdf', 'url': 'rules_url', 'type': 'pdf'}
        ],
        category: PostCategory.academic,
        publishDate: now,
        visibility: PostVisibility.specificClass,
        visibilityTargetId: 'class_10',
        authorId: 'auth_456',
        authorName: 'Mr. Smith',
        authorRole: 'Teacher',
        authorImageUrl: 'img_url',
        createdAt: now,
        isPinned: true,
        isCommentsDisabled: false,
        isLocked: true,
        isHidden: false,
        likeCount: 10,
        commentCount: 5,
        shareCount: 2,
        eventDetails: {'location': 'Hall A'},
        achievementDetails: {'type': 'Academic Achievement'},
        facebookPostUrl: 'fb_url',
        instagramPostUrl: 'ig_url',
      );

      final map = post.toMap();
      expect(map['id'], 'post_123');
      expect(map['schoolId'], 'school_abc');
      expect(map['title'], 'Science Fair');
      expect(map['category'], 'academic');
      expect(map['visibility'], 'class');
      expect(map['isPinned'], true);
      expect(map['isLocked'], true);
      expect(map['likeCount'], 10);
      expect(map['eventDetails']['location'], 'Hall A');
      expect(map['facebookPostUrl'], 'fb_url');

      // Deserialize
      final parsed = SocialPost.fromMap(map, 'post_123');
      expect(parsed.id, 'post_123');
      expect(parsed.schoolId, 'school_abc');
      expect(parsed.title, 'Science Fair');
      expect(parsed.category, PostCategory.academic);
      expect(parsed.visibility, PostVisibility.specificClass);
      expect(parsed.visibilityTargetId, 'class_10');
      expect(parsed.isPinned, true);
      expect(parsed.isLocked, true);
      expect(parsed.likeCount, 10);
      expect(parsed.eventDetails?['location'], 'Hall A');
      expect(parsed.facebookPostUrl, 'fb_url');
    });

    test('SocialPost copyWith', () {
      final post = SocialPost(
        id: 'post_123',
        schoolId: 'school_abc',
        title: 'Science Fair',
        caption: 'Join the annual fair',
        images: [],
        videos: [],
        attachments: [],
        category: PostCategory.academic,
        publishDate: now,
        visibility: PostVisibility.entireSchool,
        authorId: 'auth_456',
        authorName: 'Mr. Smith',
        authorRole: 'Teacher',
        authorImageUrl: '',
        createdAt: now,
      );

      final updated = post.copyWith(
        isPinned: true,
        likeCount: 50,
        commentCount: 15,
      );

      expect(updated.id, post.id);
      expect(updated.title, post.title);
      expect(updated.isPinned, true);
      expect(updated.likeCount, 50);
      expect(updated.commentCount, 15);
      expect(updated.isLocked, false); // should remain default
    });

    test('SocialComment Serialization & Deserialization', () {
      final comment = SocialComment(
        id: 'comment_123',
        postId: 'post_123',
        schoolId: 'school_abc',
        parentId: 'parent_comment_id',
        authorId: 'auth_789',
        authorName: 'Jane Doe',
        authorRole: 'Parent',
        authorImageUrl: 'avatar_url',
        content: 'Great event!',
        createdAt: now,
        likeCount: 4,
      );

      final map = comment.toMap();
      expect(map['id'], 'comment_123');
      expect(map['parentId'], 'parent_comment_id');
      expect(map['content'], 'Great event!');
      expect(map['likeCount'], 4);

      final parsed = SocialComment.fromMap(map, 'comment_123');
      expect(parsed.id, 'comment_123');
      expect(parsed.parentId, 'parent_comment_id');
      expect(parsed.content, 'Great event!');
      expect(parsed.likeCount, 4);
      expect(parsed.authorRole, 'Parent');
    });

    test('SocialLike & SocialReaction Serialization & Deserialization', () {
      final like = SocialLike(
        id: 'like_123',
        postId: 'post_123',
        userId: 'user_456',
        schoolId: 'school_abc',
        createdAt: now,
      );

      final likeMap = like.toMap();
      expect(likeMap['id'], 'like_123');
      expect(likeMap['userId'], 'user_456');

      final parsedLike = SocialLike.fromMap(likeMap, 'like_123');
      expect(parsedLike.id, 'like_123');
      expect(parsedLike.userId, 'user_456');

      final reaction = SocialReaction(
        id: 'reaction_123',
        postId: 'post_123',
        userId: 'user_456',
        schoolId: 'school_abc',
        reactionType: ReactionType.celebrate,
        createdAt: now,
      );

      final reactionMap = reaction.toMap();
      expect(reactionMap['id'], 'reaction_123');
      expect(reactionMap['reactionType'], 'celebrate');

      final parsedReaction = SocialReaction.fromMap(reactionMap, 'reaction_123');
      expect(parsedReaction.id, 'reaction_123');
      expect(parsedReaction.reactionType, ReactionType.celebrate);
    });
  });
}
