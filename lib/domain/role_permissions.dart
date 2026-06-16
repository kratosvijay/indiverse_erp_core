import 'package:cloud_firestore/cloud_firestore.dart';
import 'models/user.dart';
import 'models/branch.dart';

class RolePermissions {
  RolePermissions._();

  static final Map<UserRole, List<String>> schoolDefaults = {
    UserRole.admin: [
      'Manage School', 'Manage Teachers', 'Manage Students', 'Attendance Reports',
      'Exams', 'Fees', 'Analytics', 'Attendance', 'Homework', 'Marks Entry',
      'Student Progress', 'Parent Communication', 'Admissions', 'Certificates',
      'Student Records', 'Fee Collection', 'Visitor Register', 'Student Exit Requests',
      'Parent Pickup Verification', 'Vehicle Entry Logs', 'Route Management',
      'Pickup Attendance', 'Drop Attendance', 'Vehicle Management', 'Route Assignment',
      'Driver Assignment', 'Issue Books', 'Return Books', 'Fine Collection',
      'Medical Records', 'Student Health Monitoring'
    ],
    UserRole.principal: [
      'Manage School', 'Manage Teachers', 'Manage Students', 'Attendance Reports', 'Exams', 'Fees', 'Analytics'
    ],
    UserRole.vicePrincipal: [
      'Manage School', 'Manage Teachers', 'Manage Students', 'Attendance Reports', 'Exams', 'Fees', 'Analytics'
    ],
    UserRole.teacher: [
      'Attendance', 'Homework', 'Marks Entry', 'Student Progress', 'Parent Communication'
    ],
    UserRole.classTeacher: [
      'Attendance', 'Homework', 'Marks Entry', 'Student Progress', 'Parent Communication'
    ],
    UserRole.subjectTeacher: [
      'Attendance', 'Homework', 'Marks Entry', 'Student Progress', 'Parent Communication'
    ],
    UserRole.officeStaff: [
      'Admissions', 'Certificates', 'Student Records', 'Fee Collection'
    ],
    UserRole.accountant: [
      'Admissions', 'Certificates', 'Student Records', 'Fee Collection'
    ],
    UserRole.admissionOfficer: [
      'Admissions', 'Certificates', 'Student Records', 'Fee Collection'
    ],
    UserRole.gateKeeper: [
      'Visitor Register', 'Student Exit Requests', 'Parent Pickup Verification', 'Vehicle Entry Logs'
    ],
    UserRole.driver: [
      'Route Management', 'Pickup Attendance', 'Drop Attendance'
    ],
    UserRole.transportIncharge: [
      'Vehicle Management', 'Route Assignment', 'Driver Assignment'
    ],
    UserRole.librarian: [
      'Issue Books', 'Return Books', 'Fine Collection'
    ],
    UserRole.nurse: [
      'Medical Records', 'Student Health Monitoring'
    ],
    UserRole.student: [
      'Student Progress', 'Homework', 'Attendance'
    ],
    UserRole.parent: [
      'Parent Communication', 'Student Progress', 'Attendance', 'Fees'
    ],
  };

  static final Map<UserRole, List<String>> collegeDefaults = {
    UserRole.admin: [
      'Institution Management', 'Faculty Management', 'Academic Analytics',
      'Academic Oversight', 'Department Management', 'Faculty Allocation',
      'Timetable Management', 'Result Analysis', 'Attendance', 'Assignments',
      'Internal Marks', 'Semester Results', 'Lab Inventory', 'Lab Attendance',
      'Equipment Management', 'Hall Tickets', 'Seating Plans', 'Results Processing',
      'Companies', 'Placement Drives', 'Interviews', 'Offers', 'Placement Reports',
      'Hostel Rooms', 'Complaints', 'Visitor Logs'
    ],
    UserRole.principal: [
      'Institution Management', 'Faculty Management', 'Academic Analytics'
    ],
    UserRole.dean: [
      'Academic Oversight', 'Department Management'
    ],
    UserRole.hod: [
      'Department Management', 'Faculty Allocation', 'Timetable Management', 'Result Analysis'
    ],
    UserRole.faculty: [
      'Attendance', 'Assignments', 'Internal Marks', 'Semester Results'
    ],
    UserRole.academicCoordinator: [
      'Attendance', 'Assignments', 'Internal Marks', 'Semester Results'
    ],
    UserRole.labAssistant: [
      'Lab Inventory', 'Lab Attendance', 'Equipment Management'
    ],
    UserRole.officeStaff: [
      'Institution Management', 'Faculty Management', 'Academic Analytics'
    ],
    UserRole.accountant: [
      'Institution Management', 'Faculty Management', 'Academic Analytics'
    ],
    UserRole.admissionOfficer: [
      'Institution Management', 'Faculty Management', 'Academic Analytics'
    ],
    UserRole.examCellOfficer: [
      'Hall Tickets', 'Seating Plans', 'Results Processing'
    ],
    UserRole.placementOfficer: [
      'Companies', 'Placement Drives', 'Interviews', 'Offers', 'Placement Reports'
    ],
    UserRole.hostelWarden: [
      'Hostel Rooms', 'Complaints', 'Attendance', 'Visitor Logs'
    ],
    UserRole.librarian: [
      'Institution Management', 'Faculty Management'
    ],
    UserRole.transportManager: [
      'Institution Management', 'Faculty Management'
    ],
    UserRole.student: [
      'Attendance', 'Assignments', 'Semester Results'
    ],
    UserRole.parent: [
      'Attendance', 'Semester Results'
    ],
  };

  static final Map<UserRole, List<String>> universityDefaults = {
    UserRole.admin: [
      'Full University Control', 'Academic Records', 'University Administration',
      'University Exams', 'Result Processing', 'Degree Issuance',
      'Faculty Management', 'Academic Planning', 'Teaching', 'Research',
      'Student Guidance', 'PhD Supervision', 'Research Monitoring',
      'Research Projects', 'Publications', 'Funding Management'
    ],
    UserRole.viceChancellor: [
      'Full University Control'
    ],
    UserRole.registrar: [
      'Academic Records', 'University Administration'
    ],
    UserRole.controllerOfExaminations: [
      'University Exams', 'Result Processing', 'Degree Issuance'
    ],
    UserRole.dean: [
      'Faculty Management', 'Academic Planning'
    ],
    UserRole.hod: [
      'Faculty Management', 'Academic Planning'
    ],
    UserRole.professor: [
      'Teaching', 'Research', 'Student Guidance'
    ],
    UserRole.associateProfessor: [
      'Teaching', 'Research', 'Student Guidance'
    ],
    UserRole.assistantProfessor: [
      'Teaching', 'Research', 'Student Guidance'
    ],
    UserRole.researchGuide: [
      'PhD Supervision', 'Research Monitoring'
    ],
    UserRole.researchCoordinator: [
      'Research Projects', 'Publications', 'Funding Management'
    ],
    UserRole.researchAssistant: [
      'Research Projects', 'Publications', 'Funding Management'
    ],
    UserRole.officeStaff: [
      'Academic Records', 'University Administration'
    ],
    UserRole.accountant: [
      'Academic Records', 'University Administration'
    ],
    UserRole.admissionOfficer: [
      'Academic Records', 'University Administration'
    ],
    UserRole.placementOfficer: [
      'Academic Records', 'University Administration'
    ],
    UserRole.hostelWarden: [
      'Academic Records', 'University Administration'
    ],
    UserRole.librarian: [
      'Academic Records', 'University Administration'
    ],
    UserRole.student: [
      'Teaching', 'Research'
    ],
    UserRole.parent: [
      'Academic Records'
    ],
    UserRole.researchScholar: [
      'Teaching', 'Research', 'Student Guidance'
    ],
    UserRole.alumni: [
      'Academic Records'
    ],
  };

  static List<String> getAllPermissionsForInstitution(InstitutionType type) {
    switch (type) {
      case InstitutionType.school:
        return schoolDefaults[UserRole.admin]!;
      case InstitutionType.college:
        return collegeDefaults[UserRole.admin]!;
      case InstitutionType.university:
        return universityDefaults[UserRole.admin]!;
    }
  }

  static List<String> getDefaultPermissions(UserRole role, InstitutionType type) {
    switch (type) {
      case InstitutionType.school:
        return schoolDefaults[role] ?? [];
      case InstitutionType.college:
        return collegeDefaults[role] ?? [];
      case InstitutionType.university:
        return universityDefaults[role] ?? [];
    }
  }

  static Future<List<String>> getPermissionsForRole(
    UserRole role,
    InstitutionType type,
    String orgId,
    String branchId,
  ) async {
    if (orgId.isEmpty || branchId.isEmpty) {
      return getDefaultPermissions(role, type);
    }
    try {
      final doc = await FirebaseFirestore.instance
          .collection('organizations')
          .doc(orgId)
          .collection('branches')
          .doc(branchId)
          .collection('roles')
          .doc(role.value)
          .get();

      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        if (data.containsKey('permissions')) {
          return List<String>.from(data['permissions'] ?? []);
        }
      }
    } catch (e) {
      // Fallback on error
    }
    return getDefaultPermissions(role, type);
  }

  static Future<bool> hasPermission(
    UserRole role,
    String permission,
    InstitutionType type,
    String orgId,
    String branchId,
  ) async {
    if (role == UserRole.superAdmin || role == UserRole.organizationOwner) {
      return true;
    }
    final perms = await getPermissionsForRole(role, type, orgId, branchId);
    return perms.contains(permission);
  }
}
