import 'package:cloud_firestore/cloud_firestore.dart';
import 'branch.dart';

/// Hierarchical roles for Indiverse ERP multi-tenant platform.
enum UserRole {
  // ── Organization Level ───────────────────────────────────
  superAdmin,       // Platform super admin (Indiverse staff)
  organizationOwner, // Owner of an educational group

  // ── Branch Level ─────────────────────────────────────────
  admin,            // Admin for a specific branch (matches database 'admin')
  principal,        // Principal of the institution
  vicePrincipal,    // Vice principal
  dean,             // Dean of institution
  registrar,        // University registrar
  viceChancellor,   // University Vice Chancellor
  controllerOfExaminations, // Controller of Examinations
  hod,              // Head of Department (college/university)
  professor,        // Professor (university)
  associateProfessor, // Associate Professor (university)
  assistantProfessor, // Assistant Professor (university)
  faculty,          // Faculty/Lecturer (college/university)
  teacher,          // Teacher (school)
  classTeacher,     // Class teacher with extra privileges (school)
  subjectTeacher,   // Subject teacher (school)
  academicCoordinator, // Academic Coordinator
  officeStaff,      // Office administrator
  accountant,       // Financial staff
  admissionOfficer, // Admission Officer
  examCellOfficer,  // Exam Cell Officer
  placementOfficer, // Placement & internship officer (college/university)
  librarian,        // Library staff
  labAssistant,     // Lab Assistant
  hostelWarden,     // Hostel manager
  driver,           // Transport driver
  gateKeeper,       // Security / gate pass
  transportIncharge, // Transport Incharge
  transportManager, // Transport Manager
  nurse,            // School/College Nurse

  // ── User Level ───────────────────────────────────────────
  student,          // Enrolled student
  parent,           // Parent / guardian
  researchScholar,  // Research Scholar (university)
  researchGuide,    // Research Guide (university)
  researchCoordinator, // Research Coordinator (university)
  researchAssistant, // Research Assistant (university)
  alumni;           // Alumni

  String get value {
    switch (this) {
      case UserRole.superAdmin: return 'super_admin';
      case UserRole.organizationOwner: return 'organization_owner';
      case UserRole.admin: return 'admin';
      case UserRole.principal: return 'principal';
      case UserRole.vicePrincipal: return 'vice_principal';
      case UserRole.dean: return 'dean';
      case UserRole.registrar: return 'registrar';
      case UserRole.viceChancellor: return 'vice_chancellor';
      case UserRole.controllerOfExaminations: return 'controller_of_examinations';
      case UserRole.hod: return 'hod';
      case UserRole.professor: return 'professor';
      case UserRole.associateProfessor: return 'associate_professor';
      case UserRole.assistantProfessor: return 'assistant_professor';
      case UserRole.faculty: return 'faculty';
      case UserRole.teacher: return 'teacher';
      case UserRole.classTeacher: return 'class_teacher';
      case UserRole.subjectTeacher: return 'subject_teacher';
      case UserRole.academicCoordinator: return 'academic_coordinator';
      case UserRole.officeStaff: return 'office_staff';
      case UserRole.accountant: return 'accountant';
      case UserRole.admissionOfficer: return 'admission_officer';
      case UserRole.examCellOfficer: return 'exam_cell_officer';
      case UserRole.placementOfficer: return 'placement_officer';
      case UserRole.librarian: return 'librarian';
      case UserRole.labAssistant: return 'lab_assistant';
      case UserRole.hostelWarden: return 'hostel_warden';
      case UserRole.driver: return 'driver';
      case UserRole.gateKeeper: return 'gate_keeper';
      case UserRole.transportIncharge: return 'transport_incharge';
      case UserRole.transportManager: return 'transport_manager';
      case UserRole.nurse: return 'nurse';
      case UserRole.student: return 'student';
      case UserRole.parent: return 'parent';
      case UserRole.researchScholar: return 'research_scholar';
      case UserRole.researchGuide: return 'research_guide';
      case UserRole.researchCoordinator: return 'research_coordinator';
      case UserRole.researchAssistant: return 'research_assistant';
      case UserRole.alumni: return 'alumni';
    }
  }

  String get displayName {
    switch (this) {
      case UserRole.superAdmin: return 'Super Admin';
      case UserRole.organizationOwner: return 'Organization Owner';
      case UserRole.admin: return 'Branch Admin';
      case UserRole.principal: return 'Principal';
      case UserRole.vicePrincipal: return 'Vice Principal';
      case UserRole.dean: return 'Dean';
      case UserRole.registrar: return 'Registrar';
      case UserRole.viceChancellor: return 'Vice Chancellor';
      case UserRole.controllerOfExaminations: return 'Controller of Examinations';
      case UserRole.hod: return 'HOD';
      case UserRole.professor: return 'Professor';
      case UserRole.associateProfessor: return 'Associate Professor';
      case UserRole.assistantProfessor: return 'Assistant Professor';
      case UserRole.faculty: return 'Faculty';
      case UserRole.teacher: return 'Teacher';
      case UserRole.classTeacher: return 'Class Teacher';
      case UserRole.subjectTeacher: return 'Subject Teacher';
      case UserRole.academicCoordinator: return 'Academic Coordinator';
      case UserRole.officeStaff: return 'Office Staff';
      case UserRole.accountant: return 'Accountant';
      case UserRole.admissionOfficer: return 'Admission Officer';
      case UserRole.examCellOfficer: return 'Exam Cell Officer';
      case UserRole.placementOfficer: return 'Placement Officer';
      case UserRole.librarian: return 'Librarian';
      case UserRole.labAssistant: return 'Lab Assistant';
      case UserRole.hostelWarden: return 'Hostel Warden';
      case UserRole.driver: return 'Driver';
      case UserRole.gateKeeper: return 'Gate Keeper';
      case UserRole.transportIncharge: return 'Transport Incharge';
      case UserRole.transportManager: return 'Transport Manager';
      case UserRole.nurse: return 'Nurse';
      case UserRole.student: return 'Student';
      case UserRole.parent: return 'Parent';
      case UserRole.researchScholar: return 'Research Scholar';
      case UserRole.researchGuide: return 'Research Guide';
      case UserRole.researchCoordinator: return 'Research Coordinator';
      case UserRole.researchAssistant: return 'Research Assistant';
      case UserRole.alumni: return 'Alumni';
    }
  }

  static UserRole fromValue(String val) {
    if (val == 'branch_admin') return UserRole.admin;
    return UserRole.values.firstWhere(
      (e) => e.value == val,
      orElse: () => UserRole.parent,
    );
  }

  /// Roles that operate at organization level (cross-branch access)
  bool get isOrganizationLevel => this == UserRole.superAdmin || this == UserRole.organizationOwner;

  /// Roles that operate at branch level (scoped to one branch)
  bool get isBranchLevel => !isOrganizationLevel && this != UserRole.student && this != UserRole.parent && this != UserRole.researchScholar && this != UserRole.alumni;

  /// Roles typical for school institution type
  bool get isSchoolRole => this == UserRole.teacher || this == UserRole.classTeacher || this == UserRole.subjectTeacher;

  /// Roles typical for college/university institution type
  bool get isCollegeRole => this == UserRole.faculty || this == UserRole.hod || this == UserRole.placementOfficer || this == UserRole.dean || this == UserRole.professor || this == UserRole.associateProfessor || this == UserRole.assistantProfessor || this == UserRole.academicCoordinator || this == UserRole.labAssistant || this == UserRole.examCellOfficer || this == UserRole.registrar || this == UserRole.viceChancellor || this == UserRole.controllerOfExaminations || this == UserRole.researchGuide || this == UserRole.researchCoordinator || this == UserRole.researchAssistant || this == UserRole.researchScholar;

  static List<UserRole> getRolesForInstitution(InstitutionType type) {
    switch (type) {
      case InstitutionType.school:
        return [
          UserRole.admin,
          UserRole.principal,
          UserRole.vicePrincipal,
          UserRole.teacher,
          UserRole.classTeacher,
          UserRole.subjectTeacher,
          UserRole.officeStaff,
          UserRole.accountant,
          UserRole.admissionOfficer,
          UserRole.gateKeeper,
          UserRole.driver,
          UserRole.transportIncharge,
          UserRole.librarian,
          UserRole.nurse,
          UserRole.student,
          UserRole.parent,
        ];
      case InstitutionType.college:
        return [
          UserRole.admin,
          UserRole.principal,
          UserRole.dean,
          UserRole.hod,
          UserRole.faculty,
          UserRole.academicCoordinator,
          UserRole.labAssistant,
          UserRole.officeStaff,
          UserRole.accountant,
          UserRole.admissionOfficer,
          UserRole.examCellOfficer,
          UserRole.placementOfficer,
          UserRole.hostelWarden,
          UserRole.librarian,
          UserRole.transportManager,
          UserRole.student,
          UserRole.parent,
        ];
      case InstitutionType.university:
        return [
          UserRole.admin,
          UserRole.viceChancellor,
          UserRole.registrar,
          UserRole.controllerOfExaminations,
          UserRole.dean,
          UserRole.hod,
          UserRole.professor,
          UserRole.associateProfessor,
          UserRole.assistantProfessor,
          UserRole.researchGuide,
          UserRole.researchCoordinator,
          UserRole.researchAssistant,
          UserRole.officeStaff,
          UserRole.accountant,
          UserRole.admissionOfficer,
          UserRole.placementOfficer,
          UserRole.hostelWarden,
          UserRole.librarian,
          UserRole.student,
          UserRole.parent,
          UserRole.researchScholar,
          UserRole.alumni,
        ];
    }
  }

  String get idPrefix {
    switch (this) {
      case UserRole.parent: return 'PAR';
      case UserRole.student: return 'STU';
      case UserRole.teacher: return 'TCH';
      case UserRole.driver: return 'DRV';
      case UserRole.admin: return 'ADM';
      case UserRole.principal: return 'PRN';
      case UserRole.vicePrincipal: return 'VPR';
      case UserRole.officeStaff: return 'STF';
      case UserRole.accountant: return 'ACC';
      case UserRole.gateKeeper: return 'GTK';
      default:
        final cleanVal = value.replaceAll('_', '');
        return cleanVal.substring(0, cleanVal.length >= 3 ? 3 : cleanVal.length).toUpperCase();
    }
  }
}

/// Core user model for all roles in Indiverse ERP.
class UserModel {
  final String id;
  final String organizationId; // Parent organization
  final String branchId;       // Specific branch (empty for org-level roles)
  final String email;
  final String name;
  final UserRole role;
  final String phone;
  final DateTime createdAt;
  final bool isTerminated;
  final String uniqueId;       // Employee ID / Student ID / Parent Code
  final String profileImageUrl;

  UserModel({
    required this.id,
    String? organizationId,
    String? branchId,
    String? schoolId, // legacy compatibility
    required this.email,
    required this.name,
    required this.role,
    required this.phone,
    required this.createdAt,
    this.isTerminated = false,
    this.uniqueId = '',
    this.profileImageUrl = '',
  }) :
    this.organizationId = organizationId ?? schoolId ?? '',
    this.branchId = branchId ?? schoolId ?? '';

  // Compatibility getter for legacy schoolId
  String get schoolId => branchId;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'organizationId': organizationId,
      'branchId': branchId,
      'email': email,
      'name': name,
      'role': role.value,
      'phone': phone,
      'createdAt': Timestamp.fromDate(createdAt),
      'isTerminated': isTerminated,
      'uniqueId': uniqueId,
      'profileImageUrl': profileImageUrl,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map, String docId) {
    return UserModel(
      id: docId,
      // Support legacy 'schoolId' field for backwards compatibility
      organizationId: map['organizationId'] ?? map['schoolId'] ?? map['collegeId'] ?? '',
      branchId: map['branchId'] ?? map['schoolId'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      role: UserRole.fromValue(map['role'] ?? ''),
      phone: map['phone'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isTerminated: map['isTerminated'] ?? false,
      uniqueId: map['uniqueId'] ?? map['parentCode'] ?? '',
      profileImageUrl: map['profileImageUrl'] ?? '',
    );
  }
}
