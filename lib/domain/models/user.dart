import 'package:cloud_firestore/cloud_firestore.dart';

/// Hierarchical roles for Indiverse ERP multi-tenant platform.
enum UserRole {
  // ── Organization Level ───────────────────────────────────
  superAdmin,       // Platform super admin (Indiverse staff)
  organizationOwner, // Owner of an educational group

  // ── Branch Level ─────────────────────────────────────────
  admin,            // Admin for a specific branch (matches database 'admin')
  principal,        // Principal of the institution
  vicePrincipal,    // Vice principal
  hod,              // Head of Department (college/university)
  faculty,          // Faculty/Lecturer (college/university)
  teacher,          // Teacher (school)
  classTeacher,     // Class teacher with extra privileges (school)
  officeStaff,      // Office administrator
  accountant,       // Financial staff
  placementOfficer, // Placement & internship officer (college/university)
  librarian,        // Library staff
  hostelWarden,     // Hostel manager
  driver,           // Transport driver
  gateKeeper,       // Security / gate pass

  // ── User Level ───────────────────────────────────────────
  student,          // Enrolled student
  parent;           // Parent / guardian

  String get value {
    switch (this) {
      case UserRole.superAdmin: return 'super_admin';
      case UserRole.organizationOwner: return 'organization_owner';
      case UserRole.admin: return 'admin';
      case UserRole.principal: return 'principal';
      case UserRole.vicePrincipal: return 'vice_principal';
      case UserRole.hod: return 'hod';
      case UserRole.faculty: return 'faculty';
      case UserRole.teacher: return 'teacher';
      case UserRole.classTeacher: return 'class_teacher';
      case UserRole.officeStaff: return 'office_staff';
      case UserRole.accountant: return 'accountant';
      case UserRole.placementOfficer: return 'placement_officer';
      case UserRole.librarian: return 'librarian';
      case UserRole.hostelWarden: return 'hostel_warden';
      case UserRole.driver: return 'driver';
      case UserRole.gateKeeper: return 'gate_keeper';
      case UserRole.student: return 'student';
      case UserRole.parent: return 'parent';
    }
  }

  String get displayName {
    switch (this) {
      case UserRole.superAdmin: return 'Super Admin';
      case UserRole.organizationOwner: return 'Organization Owner';
      case UserRole.admin: return 'Branch Admin';
      case UserRole.principal: return 'Principal';
      case UserRole.vicePrincipal: return 'Vice Principal';
      case UserRole.hod: return 'HOD';
      case UserRole.faculty: return 'Faculty';
      case UserRole.teacher: return 'Teacher';
      case UserRole.classTeacher: return 'Class Teacher';
      case UserRole.officeStaff: return 'Office Staff';
      case UserRole.accountant: return 'Accountant';
      case UserRole.placementOfficer: return 'Placement Officer';
      case UserRole.librarian: return 'Librarian';
      case UserRole.hostelWarden: return 'Hostel Warden';
      case UserRole.driver: return 'Driver';
      case UserRole.gateKeeper: return 'Gate Keeper';
      case UserRole.student: return 'Student';
      case UserRole.parent: return 'Parent';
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
  bool get isBranchLevel => !isOrganizationLevel && this != UserRole.student && this != UserRole.parent;

  /// Roles typical for school institution type
  bool get isSchoolRole => this == UserRole.teacher || this == UserRole.classTeacher;

  /// Roles typical for college/university institution type
  bool get isCollegeRole => this == UserRole.faculty || this == UserRole.hod || this == UserRole.placementOfficer;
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
