import 'package:cloud_firestore/cloud_firestore.dart';

enum FeeStatus {
  paid,
  unpaid,
  overdue;

  String get value {
    switch (this) {
      case FeeStatus.paid: return 'paid';
      case FeeStatus.unpaid: return 'unpaid';
      case FeeStatus.overdue: return 'overdue';
    }
  }

  static FeeStatus fromValue(String val) {
    return FeeStatus.values.firstWhere(
      (e) => e.value == val,
      orElse: () => FeeStatus.unpaid,
    );
  }
}

class Fee {
  final String id;
  final String schoolId;
  final String studentId;
  final String category; // "tuition", "transport", "exam", "hostel"
  final double amount;
  final DateTime dueDate;
  final FeeStatus status;
  final DateTime? paymentDate;
  final String transactionId;

  Fee({
    required this.id,
    required this.schoolId,
    required this.studentId,
    required this.category,
    required this.amount,
    required this.dueDate,
    required this.status,
    this.paymentDate,
    this.transactionId = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'studentId': studentId,
      'category': category,
      'amount': amount,
      'dueDate': Timestamp.fromDate(dueDate),
      'status': status.value,
      'paymentDate': paymentDate != null ? Timestamp.fromDate(paymentDate!) : null,
      'transactionId': transactionId,
    };
  }

  factory Fee.fromMap(Map<String, dynamic> map, String docId) {
    return Fee(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      studentId: map['studentId'] ?? '',
      category: map['category'] ?? '',
      amount: (map['amount'] as num?)?.toDouble() ?? 0.0,
      dueDate: (map['dueDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: FeeStatus.fromValue(map['status'] ?? ''),
      paymentDate: (map['paymentDate'] as Timestamp?)?.toDate(),
      transactionId: map['transactionId'] ?? '',
    );
  }
}
