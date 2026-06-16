import 'package:cloud_firestore/cloud_firestore.dart';

import 'feature_flags.dart';

/// Available subscription plans for Indiverse ERP SaaS platform.
enum SubscriptionPlanType {
  trial,
  essential,
  growth,
  business,
  enterprise;

  String get value {
    switch (this) {
      case SubscriptionPlanType.trial: return 'trial';
      case SubscriptionPlanType.essential: return 'essential';
      case SubscriptionPlanType.growth: return 'growth';
      case SubscriptionPlanType.business: return 'business';
      case SubscriptionPlanType.enterprise: return 'enterprise';
    }
  }

  String get displayName {
    switch (this) {
      case SubscriptionPlanType.trial: return 'Free Trial';
      case SubscriptionPlanType.essential: return 'Essential';
      case SubscriptionPlanType.growth: return 'Growth';
      case SubscriptionPlanType.business: return 'Business';
      case SubscriptionPlanType.enterprise: return 'Enterprise';
    }
  }

  static SubscriptionPlanType fromValue(String val) {
    return SubscriptionPlanType.values.firstWhere(
      (e) => e.value == val,
      orElse: () => SubscriptionPlanType.trial,
    );
  }
}

/// Defines the limits and pricing for a subscription plan.
class SubscriptionPlan {
  final SubscriptionPlanType type;
  final int maxBranches;       // -1 = unlimited
  final int maxStudents;       // -1 = unlimited
  final double monthlyPrice;  // INR
  final double annualPrice;   // INR
  final List<String> enabledModules;
  final String targetDescription;

  const SubscriptionPlan({
    required this.type,
    required this.maxBranches,
    required this.maxStudents,
    required this.monthlyPrice,
    required this.annualPrice,
    required this.enabledModules,
    required this.targetDescription,
  });

  // ── Predefined plans ────────────────────────────────────────────────────────

  static const SubscriptionPlan trialPlan = SubscriptionPlan(
    type: SubscriptionPlanType.trial,
    maxBranches: 1,
    maxStudents: 100,
    monthlyPrice: 0,
    annualPrice: 0,
    enabledModules: FeatureFlags.allModules,
    targetDescription: 'Free 30-day trial with all features included',
  );

  static const SubscriptionPlan essentialPlan = SubscriptionPlan(
    type: SubscriptionPlanType.essential,
    maxBranches: 1,
    maxStudents: 500,
    monthlyPrice: 1999,
    annualPrice: 19999,
    enabledModules: FeatureFlags.allModules,
    targetDescription: 'Small Schools, Tuition Centers, Small Institutions',
  );

  static const SubscriptionPlan growthPlan = SubscriptionPlan(
    type: SubscriptionPlanType.growth,
    maxBranches: 3,
    maxStudents: 2000,
    monthlyPrice: 4999,
    annualPrice: 49999,
    enabledModules: FeatureFlags.allModules,
    targetDescription: 'Growing Schools, Small Colleges, Multi-Campus Institutions',
  );

  static const SubscriptionPlan businessPlan = SubscriptionPlan(
    type: SubscriptionPlanType.business,
    maxBranches: 10,
    maxStudents: 10000,
    monthlyPrice: 9999,
    annualPrice: 99999,
    enabledModules: FeatureFlags.allModules,
    targetDescription: 'Engineering Colleges, School Groups, Polytechnic Colleges',
  );

  static const SubscriptionPlan enterprisePlan = SubscriptionPlan(
    type: SubscriptionPlanType.enterprise,
    maxBranches: -1,  // unlimited
    maxStudents: -1,  // unlimited
    monthlyPrice: 0,  // Custom quotation
    annualPrice: 0,   // Custom quotation
    enabledModules: FeatureFlags.allModules,
    targetDescription: 'Universities, Educational Groups, Franchise Networks, Multi-State Institutions',
  );

  static SubscriptionPlan forType(SubscriptionPlanType type) {
    switch (type) {
      case SubscriptionPlanType.trial: return trialPlan;
      case SubscriptionPlanType.essential: return essentialPlan;
      case SubscriptionPlanType.growth: return growthPlan;
      case SubscriptionPlanType.business: return businessPlan;
      case SubscriptionPlanType.enterprise: return enterprisePlan;
    }
  }

  bool get isUnlimitedBranches => maxBranches == -1;
  bool get isUnlimitedStudents => maxStudents == -1;
  bool get isCustomPricing => monthlyPrice == 0 && type != SubscriptionPlanType.trial;
}

/// Subscription status for an organization.
enum SubscriptionStatus {
  trial,
  active,
  expired,
  suspended,
  cancelled;

  String get value => name;

  static SubscriptionStatus fromValue(String val) {
    return SubscriptionStatus.values.firstWhere(
      (e) => e.value == val,
      orElse: () => SubscriptionStatus.trial,
    );
  }
}

/// Payment record for subscription history.
class PaymentRecord {
  final String id;
  final String organizationId;
  final String invoiceNumber;
  final double amount;
  final double gstAmount;
  final double totalAmount;
  final String planPurchased;
  final String billingCycle; // monthly | annual
  final DateTime paymentDate;
  final String paymentStatus; // success | pending | failed
  final String paymentMethod;
  final String transactionId;
  final DateTime billingFrom;
  final DateTime billingTo;

  PaymentRecord({
    required this.id,
    required this.organizationId,
    required this.invoiceNumber,
    required this.amount,
    required this.gstAmount,
    required this.totalAmount,
    required this.planPurchased,
    required this.billingCycle,
    required this.paymentDate,
    required this.paymentStatus,
    this.paymentMethod = '',
    this.transactionId = '',
    required this.billingFrom,
    required this.billingTo,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'organizationId': organizationId,
      'invoiceNumber': invoiceNumber,
      'amount': amount,
      'gstAmount': gstAmount,
      'totalAmount': totalAmount,
      'planPurchased': planPurchased,
      'billingCycle': billingCycle,
      'paymentDate': Timestamp.fromDate(paymentDate),
      'paymentStatus': paymentStatus,
      'paymentMethod': paymentMethod,
      'transactionId': transactionId,
      'billingFrom': Timestamp.fromDate(billingFrom),
      'billingTo': Timestamp.fromDate(billingTo),
    };
  }

  factory PaymentRecord.fromMap(Map<String, dynamic> map, String docId) {
    return PaymentRecord(
      id: docId,
      organizationId: map['organizationId'] ?? '',
      invoiceNumber: map['invoiceNumber'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      gstAmount: (map['gstAmount'] ?? 0).toDouble(),
      totalAmount: (map['totalAmount'] ?? 0).toDouble(),
      planPurchased: map['planPurchased'] ?? '',
      billingCycle: map['billingCycle'] ?? 'monthly',
      paymentDate: (map['paymentDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      paymentStatus: map['paymentStatus'] ?? 'pending',
      paymentMethod: map['paymentMethod'] ?? '',
      transactionId: map['transactionId'] ?? '',
      billingFrom: (map['billingFrom'] as Timestamp?)?.toDate() ?? DateTime.now(),
      billingTo: (map['billingTo'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
