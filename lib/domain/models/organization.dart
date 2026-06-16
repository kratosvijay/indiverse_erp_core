import 'package:cloud_firestore/cloud_firestore.dart';

/// Top-level entity representing an educational organization (group, trust, institution).
class Organization {
  final String id;
  final String name;
  final String logoUrl;
  final String contactEmail;
  final String contactPhone;
  final String address;
  final String country;
  final String currency;
  final DateTime createdAt;
  final bool isActive;

  // Subscription
  final String subscriptionPlan;
  final String subscriptionStatus; // trial | active | expired | suspended | cancelled
  final DateTime? subscriptionExpiry;
  final DateTime? trialExpiry;
  final bool trialActive;
  final String billingCycle; // monthly | annual
  final int maxBranches;
  final int maxStudents;
  final List<String> enabledModules;
  final String organizationType;

  // Usage tracking & Add-ons
  final int currentBranches;
  final int currentStudents;
  final int whatsappSentMessages;
  final int whatsappRemainingCredits;
  final List<Map<String, dynamic>> whatsappRechargeHistory;
  final Map<String, dynamic> whiteLabelBranding;
  final List<Map<String, dynamic>> migrationRequests;
  final List<Map<String, dynamic>> customIntegrations;

  Organization({
    required this.id,
    required this.name,
    this.logoUrl = '',
    required this.contactEmail,
    this.contactPhone = '',
    this.address = '',
    this.country = 'IN',
    this.currency = 'INR',
    required this.createdAt,
    this.isActive = true,
    this.subscriptionPlan = 'trial',
    this.subscriptionStatus = 'trial',
    this.subscriptionExpiry,
    this.trialExpiry,
    this.trialActive = true,
    this.billingCycle = 'monthly',
    this.maxBranches = 1,
    this.maxStudents = 500,
    this.enabledModules = const [],
    this.organizationType = 'school',
    this.currentBranches = 0,
    this.currentStudents = 0,
    this.whatsappSentMessages = 0,
    this.whatsappRemainingCredits = 0,
    this.whatsappRechargeHistory = const [],
    this.whiteLabelBranding = const {},
    this.migrationRequests = const [],
    this.customIntegrations = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'logoUrl': logoUrl,
      'contactEmail': contactEmail,
      'contactPhone': contactPhone,
      'address': address,
      'country': country,
      'currency': currency,
      'createdAt': Timestamp.fromDate(createdAt),
      'isActive': isActive,
      'subscriptionPlan': subscriptionPlan,
      'subscriptionStatus': subscriptionStatus,
      'subscriptionExpiry': subscriptionExpiry != null ? Timestamp.fromDate(subscriptionExpiry!) : null,
      'trialExpiry': trialExpiry != null ? Timestamp.fromDate(trialExpiry!) : null,
      'trialActive': trialActive,
      'billingCycle': billingCycle,
      'maxBranches': maxBranches,
      'maxStudents': maxStudents,
      'enabledModules': enabledModules,
      'organizationType': organizationType,
      'currentBranches': currentBranches,
      'currentStudents': currentStudents,
      'whatsappSentMessages': whatsappSentMessages,
      'whatsappRemainingCredits': whatsappRemainingCredits,
      'whatsappRechargeHistory': whatsappRechargeHistory,
      'whiteLabelBranding': whiteLabelBranding,
      'migrationRequests': migrationRequests,
      'customIntegrations': customIntegrations,
    };
  }

  factory Organization.fromMap(Map<String, dynamic> map, String docId) {
    return Organization(
      id: docId,
      name: map['name'] ?? '',
      logoUrl: map['logoUrl'] ?? '',
      contactEmail: map['contactEmail'] ?? '',
      contactPhone: map['contactPhone'] ?? '',
      address: map['address'] ?? '',
      country: map['country'] ?? 'IN',
      currency: map['currency'] ?? 'INR',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isActive: map['isActive'] ?? true,
      subscriptionPlan: map['subscriptionPlan'] ?? 'trial',
      subscriptionStatus: map['subscriptionStatus'] ?? 'trial',
      subscriptionExpiry: (map['subscriptionExpiry'] as Timestamp?)?.toDate(),
      trialExpiry: (map['trialExpiry'] as Timestamp?)?.toDate(),
      trialActive: map['trialActive'] ?? true,
      billingCycle: map['billingCycle'] ?? 'monthly',
      maxBranches: map['maxBranches'] ?? 1,
      maxStudents: map['maxStudents'] ?? 500,
      enabledModules: List<String>.from(map['enabledModules'] ?? []),
      organizationType: map['organizationType'] ?? 'school',
      currentBranches: map['currentBranches'] ?? 0,
      currentStudents: map['currentStudents'] ?? 0,
      whatsappSentMessages: map['whatsappSentMessages'] ?? 0,
      whatsappRemainingCredits: map['whatsappRemainingCredits'] ?? 0,
      whatsappRechargeHistory: List<Map<String, dynamic>>.from(
          (map['whatsappRechargeHistory'] as List?)?.map((x) => Map<String, dynamic>.from(x)) ?? []),
      whiteLabelBranding: Map<String, dynamic>.from(map['whiteLabelBranding'] ?? {}),
      migrationRequests: List<Map<String, dynamic>>.from(
          (map['migrationRequests'] as List?)?.map((x) => Map<String, dynamic>.from(x)) ?? []),
      customIntegrations: List<Map<String, dynamic>>.from(
          (map['customIntegrations'] as List?)?.map((x) => Map<String, dynamic>.from(x)) ?? []),
    );
  }

  Organization copyWith({
    String? name,
    String? logoUrl,
    String? contactEmail,
    String? contactPhone,
    String? address,
    bool? isActive,
    String? subscriptionPlan,
    String? subscriptionStatus,
    DateTime? subscriptionExpiry,
    bool? trialActive,
    int? maxBranches,
    int? maxStudents,
    List<String>? enabledModules,
    String? organizationType,
    int? currentBranches,
    int? currentStudents,
    int? whatsappSentMessages,
    int? whatsappRemainingCredits,
    List<Map<String, dynamic>>? whatsappRechargeHistory,
    Map<String, dynamic>? whiteLabelBranding,
    List<Map<String, dynamic>>? migrationRequests,
    List<Map<String, dynamic>>? customIntegrations,
  }) {
    return Organization(
      id: id,
      name: name ?? this.name,
      logoUrl: logoUrl ?? this.logoUrl,
      contactEmail: contactEmail ?? this.contactEmail,
      contactPhone: contactPhone ?? this.contactPhone,
      address: address ?? this.address,
      country: country,
      currency: currency,
      createdAt: createdAt,
      isActive: isActive ?? this.isActive,
      subscriptionPlan: subscriptionPlan ?? this.subscriptionPlan,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      subscriptionExpiry: subscriptionExpiry ?? this.subscriptionExpiry,
      trialExpiry: trialExpiry,
      trialActive: trialActive ?? this.trialActive,
      billingCycle: billingCycle,
      maxBranches: maxBranches ?? this.maxBranches,
      maxStudents: maxStudents ?? this.maxStudents,
      enabledModules: enabledModules ?? this.enabledModules,
      organizationType: organizationType ?? this.organizationType,
      currentBranches: currentBranches ?? this.currentBranches,
      currentStudents: currentStudents ?? this.currentStudents,
      whatsappSentMessages: whatsappSentMessages ?? this.whatsappSentMessages,
      whatsappRemainingCredits: whatsappRemainingCredits ?? this.whatsappRemainingCredits,
      whatsappRechargeHistory: whatsappRechargeHistory ?? this.whatsappRechargeHistory,
      whiteLabelBranding: whiteLabelBranding ?? this.whiteLabelBranding,
      migrationRequests: migrationRequests ?? this.migrationRequests,
      customIntegrations: customIntegrations ?? this.customIntegrations,
    );
  }
}
