import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../domain/models/social_post.dart';
import '../../domain/models/social_comment.dart';
import '../../domain/models/social_reaction.dart';
import '../../domain/models/notification_model.dart';
import 'firestore_service.dart';
import 'fcm_service.dart';

class SocialFeedService extends GetxService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirestoreService _firestoreService = Get.find<FirestoreService>();

  // --- POST OPERATIONS ---

  // Stream of posts for a school
  Stream<List<SocialPost>> streamPosts({
    required String schoolId,
    bool includeHidden = false,
  }) {
    Query query = _db
        .collection('social_posts')
        .where('schoolId', isEqualTo: schoolId);

    if (!includeHidden) {
      query = query.where('isHidden', isEqualTo: false);
    }

    // Sort pinned posts first, then newest
    return query.snapshots().map((snapshot) {
      final posts = snapshot.docs
          .map((doc) => SocialPost.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();

      // Sort programmatically to avoid complex composite index requirements in Firestore
      posts.sort((a, b) {
        if (a.isPinned != b.isPinned) {
          return a.isPinned ? -1 : 1;
        }
        return b.publishDate.compareTo(a.publishDate);
      });
      return posts;
    });
  }

  // Create post (includes transaction/notification)
  Future<void> createPost(SocialPost post) async {
    await _firestoreService.createDocument(
      collection: 'social_posts',
      id: post.id,
      data: post.toMap(),
    );

    // Send mock FCM notifications and add notice to notifications collection
    try {
      await _publishPostNotifications(post);
    } catch (e) {
      Get.log("FCM social notification warning: $e");
    }
  }

  // Update post fields (moderation)
  Future<void> updatePostFields(String postId, Map<String, dynamic> data) async {
    await _firestoreService.updateDocument(
      collection: 'social_posts',
      id: postId,
      data: data,
    );
  }

  // Delete post
  Future<void> deletePost(String postId) async {
    // Delete the post
    await _firestoreService.deleteDocument(
      collection: 'social_posts',
      id: postId,
    );

    // Clean up associated comments, likes, and reactions (asynchronously in background)
    _cleanAssociatedPostData(postId);
  }

  // --- COMMENTS OPERATIONS ---

  // Stream comments for a post
  Stream<List<SocialComment>> streamComments(String postId) {
    return _db
        .collection('social_comments')
        .where('postId', isEqualTo: postId)
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => SocialComment.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Add Comment
  Future<void> addComment(SocialComment comment) async {
    final postRef = _db.collection('social_posts').doc(comment.postId);

    await _db.runTransaction((transaction) async {
      final postDoc = await transaction.get(postRef);
      if (!postDoc.exists) throw Exception("Post not found");

      // Create comment document
      final commentRef = _db.collection('social_comments').doc(comment.id);
      transaction.set(commentRef, comment.toMap());

      // Increment comment count
      final currentComments = (postDoc.data()?['commentCount'] as num?)?.toInt() ?? 0;
      transaction.update(postRef, {'commentCount': currentComments + 1});
    });
  }

  // Delete Comment
  Future<void> deleteComment(String commentId, String postId) async {
    final commentRef = _db.collection('social_comments').doc(commentId);
    final postRef = _db.collection('social_posts').doc(postId);

    await _db.runTransaction((transaction) async {
      final postDoc = await transaction.get(postRef);
      if (!postDoc.exists) throw Exception("Post not found");

      // Delete the comment
      transaction.delete(commentRef);

      // Decrement comment count
      final currentComments = (postDoc.data()?['commentCount'] as num?)?.toInt() ?? 0;
      transaction.update(postRef, {
        'commentCount': currentComments > 0 ? currentComments - 1 : 0
      });
    });

    // Also delete any replies to this comment
    final replies = await _db
        .collection('social_comments')
        .where('parentId', isEqualTo: commentId)
        .get();

    final batch = _db.batch();
    for (var doc in replies.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  // --- LIKES & REACTIONS ---

  // Get like state for user
  Stream<bool> isPostLiked(String postId, String userId) {
    final likeId = "${postId}_$userId";
    return _db
        .collection('social_likes')
        .doc(likeId)
        .snapshots()
        .map((snapshot) => snapshot.exists);
  }

  // Toggle Like
  Future<void> toggleLike({
    required String postId,
    required String userId,
    required String schoolId,
  }) async {
    final likeId = "${postId}_$userId";
    final likeRef = _db.collection('social_likes').doc(likeId);
    final postRef = _db.collection('social_posts').doc(postId);

    await _db.runTransaction((transaction) async {
      final postDoc = await transaction.get(postRef);
      if (!postDoc.exists) throw Exception("Post not found");

      final likeDoc = await transaction.get(likeRef);
      final currentLikes = (postDoc.data()?['likeCount'] as num?)?.toInt() ?? 0;

      if (likeDoc.exists) {
        // Unlike
        transaction.delete(likeRef);
        transaction.update(postRef, {
          'likeCount': currentLikes > 0 ? currentLikes - 1 : 0
        });
      } else {
        // Like
        final like = SocialLike(
          id: likeId,
          postId: postId,
          userId: userId,
          schoolId: schoolId,
          createdAt: DateTime.now(),
        );
        transaction.set(likeRef, like.toMap());
        transaction.update(postRef, {'likeCount': currentLikes + 1});
      }
    });
  }

  // Get reaction state for user
  Stream<ReactionType?> getUserReaction(String postId, String userId) {
    final reactionId = "${postId}_$userId";
    return _db
        .collection('social_reactions')
        .doc(reactionId)
        .snapshots()
        .map((doc) {
          if (!doc.exists || doc.data() == null) return null;
          return ReactionType.fromValue(doc.data()!['reactionType'] ?? '');
        });
  }

  // Set emoji reaction
  Future<void> setReaction({
    required String postId,
    required String userId,
    required String schoolId,
    required ReactionType reactionType,
  }) async {
    final reactionId = "${postId}_$userId";
    final reactionRef = _db.collection('social_reactions').doc(reactionId);

    // Save reaction
    final reaction = SocialReaction(
      id: reactionId,
      postId: postId,
      userId: userId,
      schoolId: schoolId,
      reactionType: reactionType,
      createdAt: DateTime.now(),
    );
    await reactionRef.set(reaction.toMap());
  }

  // Clear emoji reaction
  Future<void> clearReaction(String postId, String userId) async {
    final reactionId = "${postId}_$userId";
    await _db.collection('social_reactions').doc(reactionId).delete();
  }

  // --- PRIVATE UTILITIES ---

  Future<void> _cleanAssociatedPostData(String postId) async {
    try {
      final batch = _db.batch();

      // Comments
      final comments = await _db
          .collection('social_comments')
          .where('postId', isEqualTo: postId)
          .get();
      for (var doc in comments.docs) {
        batch.delete(doc.reference);
      }

      // Likes
      final likes = await _db
          .collection('social_likes')
          .where('postId', isEqualTo: postId)
          .get();
      for (var doc in likes.docs) {
        batch.delete(doc.reference);
      }

      // Reactions
      final reactions = await _db
          .collection('social_reactions')
          .where('postId', isEqualTo: postId)
          .get();
      for (var doc in reactions.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();
    } catch (e) {
      Get.log("Error cleaning up post associated data: $e");
    }
  }

  // Simulate FCM topic notifications & write to notifications DB
  Future<void> _publishPostNotifications(SocialPost post) async {
    String topic = FcmService.getSchoolTopic(post.schoolId);
    String targetDesc = "Entire School";

    if (post.visibility == PostVisibility.specificClass && post.visibilityTargetId != null) {
      topic = FcmService.getClassTopic(post.schoolId, post.visibilityTargetId!);
      targetDesc = "Class ${post.visibilityTargetId}";
    } else if (post.visibility == PostVisibility.specificSection && post.visibilityTargetId != null) {
      topic = FcmService.getSectionTopic(post.schoolId, post.visibilityTargetId!);
      targetDesc = "Section ${post.visibilityTargetId}";
    }

    final String notificationTitle = "${post.category.value.capitalizeFirst}: ${post.title}";
    final String notificationBody = post.caption.length > 80
        ? "${post.caption.substring(0, 77)}..."
        : post.caption;

    Get.log("[FCM] Broadcasting notification to topic: $topic");
    Get.log("[FCM] Message Title: $notificationTitle");
    Get.log("[FCM] Message Body: $notificationBody");

    // Retrieve parents in school/class to add in-app notifications
    // We fetch students and match class/section if restricted, otherwise fetch all school parents
    QuerySnapshot studentsSnap;
    if (post.visibility == PostVisibility.specificClass) {
      studentsSnap = await _db
          .collection('students')
          .where('schoolId', isEqualTo: post.schoolId)
          .where('classId', isEqualTo: post.visibilityTargetId)
          .get();
    } else if (post.visibility == PostVisibility.specificSection) {
      studentsSnap = await _db
          .collection('students')
          .where('schoolId', isEqualTo: post.schoolId)
          .where('sectionId', isEqualTo: post.visibilityTargetId)
          .get();
    } else {
      studentsSnap = await _db
          .collection('students')
          .where('schoolId', isEqualTo: post.schoolId)
          .get();
    }

    final parentIds = studentsSnap.docs
        .map((doc) => doc.data() as Map<String, dynamic>)
        .map((data) => data['parentId'] as String?)
        .whereType<String>()
        .toSet();

    // Write a notification document for each parent in Firestore
    final batch = _db.batch();
    for (var parentId in parentIds) {
      final docId = _db.collection('notifications').doc().id;
      final notification = NotificationModel(
        id: docId,
        schoolId: post.schoolId,
        userId: parentId,
        title: notificationTitle,
        body: notificationBody,
        sentAt: DateTime.now(),
      );
      final ref = _db.collection('notifications').doc(docId);
      batch.set(ref, notification.toMap());
    }

    if (parentIds.isNotEmpty) {
      await batch.commit();
      Get.log("[FCM] In-app notifications stored for ${parentIds.length} parents targeting $targetDesc");
    }
  }
}
