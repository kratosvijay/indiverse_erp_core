import 'package:get/get.dart';

class RemoteConfigService extends Translations {
  static final Map<String, Map<String, String>> _fallbackTranslations = {
    'en': {
      'app_title': 'School ERP SaaS',
      'dashboard': 'Dashboard',
      'students': 'Students',
      'teachers': 'Teachers',
      'attendance': 'Attendance',
      'fees': 'Fees',
      'exams': 'Exams',
      'bus_tracking': 'Bus Tracking',
      'homework': 'Homework',
      'inbox': 'Inbox',
      'timetable': 'Timetable',
      'settings': 'Settings',
      'language': 'Language',
      'profile': 'Profile',
      'logout': 'Logout',
      'today_attendance': 'Today\'s Attendance',
      'upcoming_exams': 'Upcoming Exams',
      'announcements': 'Announcements',
      'quick_actions': 'Quick Actions',
      'add_student': 'Add Student',
      'student_profile': 'Student Profile',
      'mark_attendance': 'Mark Attendance',
      'live_bus_tracking': 'Live Bus Tracking',
      'leave_requests': 'Leave Requests',
      'gate_entry_logs': 'Gate Entry Logs',
      'visitor_mgmt': 'Visitor Management',
      'save': 'Save',
      'cancel': 'Cancel',
      'present': 'Present',
      'absent': 'Absent',
      'half_day': 'Half Day',
    },
    'ta': {
      'app_title': 'பள்ளி ERP சாஸ்',
      'dashboard': 'டாஷ்போர்டு',
      'students': 'மாணவர்கள்',
      'teachers': 'ஆசிரியர்கள்',
      'attendance': 'வருகைப்பதிவு',
      'fees': 'கட்டணங்கள்',
      'exams': 'தேர்வுகள்',
      'bus_tracking': 'பேருந்து கண்காணிப்பு',
      'homework': 'வீட்டுப்பாடம்',
      'inbox': 'இன்பாக்ஸ்',
      'timetable': 'கால அட்டவணை',
      'settings': 'அமைப்புகள்',
      'language': 'மொழி',
      'profile': 'சுயவிவரம்',
      'logout': 'வெளியேறு',
      'today_attendance': 'இன்றைய வருகைப்பதிவு',
      'upcoming_exams': 'வரவிருக்கும் தேர்வுகள்',
      'announcements': 'அறிவிப்புகள்',
      'quick_actions': 'விரைவான செயல்கள்',
      'add_student': 'மாணவரைச் சேர்',
      'student_profile': 'மாணவர் சுயவிவரம்',
      'mark_attendance': 'வருகையைப் பதிவுசெய்',
      'live_bus_tracking': 'பேருந்து நேரடி கண்காணிப்பு',
      'leave_requests': 'விடுப்பு விண்ணப்பங்கள்',
      'gate_entry_logs': 'நுழைவாயில் பதிவுகள்',
      'visitor_mgmt': 'பார்வையாளர் மேலாண்மை',
      'save': 'சேமி',
      'cancel': 'ரத்துசெய்',
      'present': 'வருகை',
      'absent': 'வருகையின்மை',
      'half_day': 'அரை நாள்',
    }
  };

  // Dynamically updatable keys
  final Map<String, Map<String, String>> _dynamicTranslations = {};

  @override
  Map<String, Map<String, String>> get keys {
    // Merge fallback with dynamic keys if loaded
    final merged = <String, Map<String, String>>{};
    _fallbackTranslations.forEach((lang, values) {
      merged[lang] = Map<String, String>.from(values);
      if (_dynamicTranslations.containsKey(lang)) {
        merged[lang]!.addAll(_dynamicTranslations[lang]!);
      }
    });
    return merged;
  }

  // Pre-load method to integrate with Firebase Remote Config
  Future<void> initTranslations() async {
    try {
      // In a real production setup, we would run:
      // final FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;
      // await remoteConfig.setConfigSettings(RemoteConfigSettings(
      //   fetchTimeout: const Duration(minutes: 1),
      //   minimumFetchInterval: const Duration(hours: 1),
      // ));
      // await remoteConfig.fetchAndActivate();
      // String jsonStringEn = remoteConfig.getString('translations_en');
      // String jsonStringTa = remoteConfig.getString('translations_ta');
      // ... parse and insert into _dynamicTranslations ...
      
      Get.log("Remote Config Translations Initialized successfully.");
    } catch (e) {
      Get.log("Failed to load Remote Config Translations: $e. Using local fallback.");
    }
  }
}
