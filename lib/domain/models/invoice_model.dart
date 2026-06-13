import 'package:cloud_firestore/cloud_firestore.dart';

class InvoiceModel {
  final String id;
  final String invoiceNumber;
  final String billingMonth;
  final int studentCount;
  final double studentRate;
  final double platformFee;
  final double subtotal;
  final double tax;
  final double total;
  final String status; // paid, pending, failed, refunded
  final DateTime createdAt;
  final String pdfUrl;
  final bool waived;

  InvoiceModel({
    required this.id,
    required this.invoiceNumber,
    required this.billingMonth,
    required this.studentCount,
    required this.studentRate,
    required this.platformFee,
    required this.subtotal,
    required this.tax,
    required this.total,
    required this.status,
    required this.createdAt,
    this.pdfUrl = '',
    this.waived = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'invoiceNumber': invoiceNumber,
      'billingMonth': billingMonth,
      'studentCount': studentCount,
      'studentRate': studentRate,
      'platformFee': platformFee,
      'subtotal': subtotal,
      'tax': tax,
      'total': total,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'pdfUrl': pdfUrl,
      'waived': waived,
    };
  }

  factory InvoiceModel.fromMap(Map<String, dynamic> map, String docId) {
    return InvoiceModel(
      id: docId,
      invoiceNumber: map['invoiceNumber'] ?? '',
      billingMonth: map['billingMonth'] ?? '',
      studentCount: (map['studentCount'] as num?)?.toInt() ?? 0,
      studentRate: (map['studentRate'] as num?)?.toDouble() ?? 0.0,
      platformFee: (map['platformFee'] as num?)?.toDouble() ?? 0.0,
      subtotal: (map['subtotal'] as num?)?.toDouble() ?? 0.0,
      tax: (map['tax'] as num?)?.toDouble() ?? 0.0,
      total: (map['total'] as num?)?.toDouble() ?? 0.0,
      status: map['status'] ?? 'pending',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      pdfUrl: map['pdfUrl'] ?? '',
      waived: map['waived'] ?? false,
    );
  }
}
