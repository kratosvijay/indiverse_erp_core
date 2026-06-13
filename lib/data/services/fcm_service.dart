import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

class FcmService extends GetxService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  Future<FcmService> init() async {
    // Request permissions (critical for iOS)
    NotificationSettings settings = await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      Get.log('User granted FCM permission');
    }

    // Configure foreground notifications behavior
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Set up message listeners
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      Get.log("FCM Message received in foreground: ${message.notification?.title}");
      Get.snackbar(
        message.notification?.title ?? "Notification",
        message.notification?.body ?? "",
        snackPosition: SnackPosition.TOP,
      );
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      Get.log("FCM Message clicked: ${message.data}");
      // Can add deep linking navigation here
    });

    return this;
  }

  // Get device FCM token
  Future<String?> getToken() async {
    return await _fcm.getToken();
  }

  // Subscribe to a topic (e.g. school-wide: school_schoolId, class: class_classId, etc.)
  Future<void> subscribeToTopic(String topic) async {
    await _fcm.subscribeToTopic(topic);
    Get.log("Subscribed to FCM topic: $topic");
  }

  // Unsubscribe from a topic
  Future<void> unsubscribeFromTopic(String topic) async {
    await _fcm.unsubscribeFromTopic(topic);
    Get.log("Unsubscribed from FCM topic: $topic");
  }

  // Helper helper to generate topic names safely
  static String getSchoolTopic(String schoolId) => 'school_$schoolId';
  static String getClassTopic(String schoolId, String classId) => 'class_${schoolId}_$classId';
  static String getSectionTopic(String schoolId, String sectionId) => 'section_${schoolId}_$sectionId';
}
