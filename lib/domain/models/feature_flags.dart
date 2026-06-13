/// Feature flag keys for all modules in Indiverse ERP.
/// Each branch has an `enabledModules` list that contains these keys.
///
/// Usage:
///   branch.hasModule(FeatureFlags.attendance)
///   BranchController.instance.hasModule(FeatureFlags.placements)
abstract class FeatureFlags {
  FeatureFlags._();

  // ═══════════════════════════════════════════════════════
  // COMMON MODULES — Available to all institution types
  // ═══════════════════════════════════════════════════════
  static const String attendance = 'attendance';
  static const String fees = 'fees';
  static const String notifications = 'notifications';
  static const String messaging = 'messaging';
  static const String certificates = 'certificates';
  static const String library = 'library';
  static const String transport = 'transport';
  static const String hostel = 'hostel';
  static const String announcements = 'announcements';
  static const String reports = 'reports';
  static const String analytics = 'analytics';
  static const String leaveManagement = 'leave_management';
  static const String socialFeed = 'social_feed';
  static const String timetable = 'timetable';
  static const String gateSecurity = 'gate_security';
  static const String parentPortal = 'parent_portal';
  static const String userManagement = 'user_management';
  static const String examinations = 'examinations';
  static const String marks = 'marks';

  // ═══════════════════════════════════════════════════════
  // SCHOOL MODULES — Only for institutionType: school
  // ═══════════════════════════════════════════════════════
  static const String homework = 'homework';
  static const String classTeacher = 'class_teacher';
  static const String dailyDiary = 'daily_diary';
  static const String pta = 'pta';

  // ═══════════════════════════════════════════════════════
  // COLLEGE MODULES — Only for institutionType: college
  // ═══════════════════════════════════════════════════════
  static const String assignments = 'assignments';
  static const String gpa = 'gpa';
  static const String cgpa = 'cgpa';
  static const String credits = 'credits';
  static const String placements = 'placements';
  static const String internships = 'internships';
  static const String research = 'research';

  // ═══════════════════════════════════════════════════════
  // UNIVERSITY MODULES — Only for institutionType: university
  // ═══════════════════════════════════════════════════════
  static const String multiCampus = 'multi_campus';
  static const String accreditation = 'accreditation';
  static const String phdTracking = 'phd_tracking';
  static const String centralExam = 'central_exam';
  static const String researchTracking = 'research_tracking';

  // ═══════════════════════════════════════════════════════
  // SAAS PLAN BUNDLES — Default module sets per plan
  // ═══════════════════════════════════════════════════════

  /// Starter plan modules (1 branch, 500 students)
  static const List<String> starterModules = [
    attendance, fees, notifications, homework, parentPortal, announcements,
  ];

  /// Growth plan modules (2 branches, 2000 students)
  static const List<String> growthModules = [
    attendance, fees, notifications, homework, parentPortal, announcements,
    transport, library, certificates, leaveManagement, analytics, timetable,
    socialFeed, examinations, marks,
  ];

  /// Professional plan modules (5 branches, 10,000 students)
  static const List<String> professionalModules = [
    attendance, fees, notifications, homework, parentPortal, announcements,
    transport, library, certificates, leaveManagement, analytics, timetable,
    socialFeed, examinations, marks, gateSecurity, messaging,
    assignments, gpa, cgpa, credits, placements, internships,
    hostel, reports, userManagement,
  ];

  /// Enterprise plan modules (unlimited)
  static const List<String> enterpriseModules = [
    attendance, fees, notifications, homework, parentPortal, announcements,
    transport, library, certificates, leaveManagement, analytics, timetable,
    socialFeed, examinations, marks, gateSecurity, messaging,
    assignments, gpa, cgpa, credits, placements, internships,
    hostel, reports, userManagement, classTeacher, dailyDiary, pta,
    research, multiCampus, accreditation, phdTracking, centralExam, researchTracking,
  ];

  static List<String> modulesForPlan(String plan) {
    switch (plan) {
      case 'starter': return starterModules;
      case 'growth': return growthModules;
      case 'professional': return professionalModules;
      case 'enterprise': return enterpriseModules;
      default: return starterModules;
    }
  }
}
