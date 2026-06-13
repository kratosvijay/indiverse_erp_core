import 'package:cloud_firestore/cloud_firestore.dart';

class PricingConfig {
  final double platformFee;
  final double perStudentRate;
  final DateTime effectiveDate;

  PricingConfig({
    required this.platformFee,
    required this.perStudentRate,
    required this.effectiveDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'platformFee': platformFee,
      'perStudentRate': perStudentRate,
      'effectiveDate': Timestamp.fromDate(effectiveDate),
    };
  }

  factory PricingConfig.fromMap(Map<String, dynamic> map) {
    return PricingConfig(
      platformFee: (map['platformFee'] as num?)?.toDouble() ?? 1000.0,
      perStudentRate: (map['perStudentRate'] as num?)?.toDouble() ?? 10.0,
      effectiveDate: (map['effectiveDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
