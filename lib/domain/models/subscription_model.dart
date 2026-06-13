import 'package:cloud_firestore/cloud_firestore.dart';

class SubscriptionModel {
  final String subscriptionId;
  final String schoolId;
  final String planId;
  final double mandateAmount;
  final String paymentMethod;
  final String status; // active, pending, grace_period, suspended
  final DateTime createdDate;
  final DateTime nextBillingDate;
  final DateTime? gracePeriodStart;
  final DateTime? lastPaymentFailedAt;
  final double platformFee;
  final double perStudentRate;

  SubscriptionModel({
    required this.subscriptionId,
    required this.schoolId,
    required this.planId,
    required this.mandateAmount,
    required this.paymentMethod,
    required this.status,
    required this.createdDate,
    required this.nextBillingDate,
    this.gracePeriodStart,
    this.lastPaymentFailedAt,
    this.platformFee = 1000.0,
    this.perStudentRate = 10.0,
  });

  Map<String, dynamic> toMap() {
    return {
      'subscriptionId': subscriptionId,
      'schoolId': schoolId,
      'planId': planId,
      'mandateAmount': mandateAmount,
      'paymentMethod': paymentMethod,
      'status': status,
      'createdDate': Timestamp.fromDate(createdDate),
      'nextBillingDate': Timestamp.fromDate(nextBillingDate),
      if (gracePeriodStart != null) 'gracePeriodStart': Timestamp.fromDate(gracePeriodStart!),
      if (lastPaymentFailedAt != null) 'lastPaymentFailedAt': Timestamp.fromDate(lastPaymentFailedAt!),
      'platformFee': platformFee,
      'perStudentRate': perStudentRate,
    };
  }

  factory SubscriptionModel.fromMap(Map<String, dynamic> map) {
    return SubscriptionModel(
      subscriptionId: map['subscriptionId'] ?? '',
      schoolId: map['schoolId'] ?? '',
      planId: map['planId'] ?? '',
      mandateAmount: (map['mandateAmount'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: map['paymentMethod'] ?? '',
      status: map['status'] ?? 'pending',
      createdDate: (map['createdDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      nextBillingDate: (map['nextBillingDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      gracePeriodStart: (map['gracePeriodStart'] as Timestamp?)?.toDate(),
      lastPaymentFailedAt: (map['lastPaymentFailedAt'] as Timestamp?)?.toDate(),
      platformFee: (map['platformFee'] as num?)?.toDouble() ?? 1000.0,
      perStudentRate: (map['perStudentRate'] as num?)?.toDouble() ?? 10.0,
    );
  }
}
