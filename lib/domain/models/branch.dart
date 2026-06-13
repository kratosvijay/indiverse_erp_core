import 'package:cloud_firestore/cloud_firestore.dart';

/// Institution type determines which modules are available for a branch.
enum InstitutionType {
  school,
  college,
  university;

  String get value {
    switch (this) {
      case InstitutionType.school: return 'school';
      case InstitutionType.college: return 'college';
      case InstitutionType.university: return 'university';
    }
  }

  String get displayName {
    switch (this) {
      case InstitutionType.school: return 'School';
      case InstitutionType.college: return 'College';
      case InstitutionType.university: return 'University';
    }
  }

  static InstitutionType fromValue(String val) {
    return InstitutionType.values.firstWhere(
      (e) => e.value == val,
      orElse: () => InstitutionType.school,
    );
  }
}

/// Branch represents a single institution within an Organization.
/// Example: "ABC CBSE School" is a branch of "ABC Educational Group".
class Branch {
  final String id;
  final String organizationId;
  final String name;
  final String code; // Short code: CBSE, ENG, etc. Used in student ID generation
  final InstitutionType institutionType;
  final List<String> enabledModules; // Active feature flags for this branch
  final BranchSettings settings;
  final String logoUrl;
  final bool isActive;
  final int currentStudentCount;
  final DateTime createdAt;

  Branch({
    required this.id,
    required this.organizationId,
    required this.name,
    required this.code,
    required this.institutionType,
    this.enabledModules = const [],
    required this.settings,
    this.logoUrl = '',
    this.isActive = true,
    this.currentStudentCount = 0,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'organizationId': organizationId,
      'name': name,
      'code': code,
      'institutionType': institutionType.value,
      'enabledModules': enabledModules,
      'settings': settings.toMap(),
      'logoUrl': logoUrl,
      'isActive': isActive,
      'currentStudentCount': currentStudentCount,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory Branch.fromMap(Map<String, dynamic> map, String docId) {
    return Branch(
      id: docId,
      organizationId: map['organizationId'] ?? '',
      name: map['name'] ?? '',
      code: map['code'] ?? 'BRN',
      institutionType: InstitutionType.fromValue(map['institutionType'] ?? 'school'),
      enabledModules: List<String>.from(map['enabledModules'] ?? []),
      settings: BranchSettings.fromMap(map['settings'] as Map<String, dynamic>? ?? {}),
      logoUrl: map['logoUrl'] ?? '',
      isActive: map['isActive'] ?? true,
      currentStudentCount: map['currentStudentCount'] ?? 0,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  bool hasModule(String moduleKey) => enabledModules.contains(moduleKey);
}

/// Configuration settings for a branch.
class BranchSettings {
  final String address;
  final String city;
  final String state;
  final String country;
  final String timezone;
  final String academicYear; // e.g., "2025-2026"
  final String currency;
  final String principalName;
  final String contactPhone;
  final String contactEmail;
  final String affiliation; // e.g., "CBSE", "State Board", "Anna University"
  final String affiliationNumber;

  BranchSettings({
    this.address = '',
    this.city = '',
    this.state = '',
    this.country = 'IN',
    this.timezone = 'Asia/Kolkata',
    this.academicYear = '',
    this.currency = 'INR',
    this.principalName = '',
    this.contactPhone = '',
    this.contactEmail = '',
    this.affiliation = '',
    this.affiliationNumber = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'timezone': timezone,
      'academicYear': academicYear,
      'currency': currency,
      'principalName': principalName,
      'contactPhone': contactPhone,
      'contactEmail': contactEmail,
      'affiliation': affiliation,
      'affiliationNumber': affiliationNumber,
    };
  }

  factory BranchSettings.fromMap(Map<String, dynamic> map) {
    return BranchSettings(
      address: map['address'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      country: map['country'] ?? 'IN',
      timezone: map['timezone'] ?? 'Asia/Kolkata',
      academicYear: map['academicYear'] ?? '',
      currency: map['currency'] ?? 'INR',
      principalName: map['principalName'] ?? '',
      contactPhone: map['contactPhone'] ?? '',
      contactEmail: map['contactEmail'] ?? '',
      affiliation: map['affiliation'] ?? '',
      affiliationNumber: map['affiliationNumber'] ?? '',
    );
  }
}
