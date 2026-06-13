import 'package:cloud_firestore/cloud_firestore.dart';

class CertificateRequest {
  final String id;
  final String schoolId;
  final String studentId;
  final String studentName;
  final String classId;
  final String sectionId;
  final String parentId;
  final String certificateType; // e.g. "Bonafide", "Study", "Conduct", etc.
  final String purpose;
  final DateTime requiredDate;
  final String remarks;
  final String status; // pending, under_review, approved, rejected, clarification_requested, preparing, ready, issued
  final DateTime createdAt;
  final String teacherRemarks;
  final String principalRemarks;
  final DateTime? issueDate;
  final String signedBy;
  final String verificationCode;
  final String verificationUrl;
  final String pdfUrl;
  final List<String> attachments;

  CertificateRequest({
    required this.id,
    required this.schoolId,
    required this.studentId,
    required this.studentName,
    required this.classId,
    required this.sectionId,
    required this.parentId,
    required this.certificateType,
    required this.purpose,
    required this.requiredDate,
    this.remarks = '',
    this.status = 'pending',
    required this.createdAt,
    this.teacherRemarks = '',
    this.principalRemarks = '',
    this.issueDate,
    this.signedBy = '',
    this.verificationCode = '',
    this.verificationUrl = '',
    this.pdfUrl = '',
    this.attachments = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'studentId': studentId,
      'studentName': studentName,
      'classId': classId,
      'sectionId': sectionId,
      'parentId': parentId,
      'certificateType': certificateType,
      'purpose': purpose,
      'requiredDate': Timestamp.fromDate(requiredDate),
      'remarks': remarks,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'teacherRemarks': teacherRemarks,
      'principalRemarks': principalRemarks,
      'issueDate': issueDate != null ? Timestamp.fromDate(issueDate!) : null,
      'signedBy': signedBy,
      'verificationCode': verificationCode,
      'verificationUrl': verificationUrl,
      'pdfUrl': pdfUrl,
      'attachments': attachments,
    };
  }

  factory CertificateRequest.fromMap(Map<String, dynamic> map, String docId) {
    return CertificateRequest(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      studentId: map['studentId'] ?? '',
      studentName: map['studentName'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      parentId: map['parentId'] ?? '',
      certificateType: map['certificateType'] ?? '',
      purpose: map['purpose'] ?? '',
      requiredDate: (map['requiredDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      remarks: map['remarks'] ?? '',
      status: map['status'] ?? 'pending',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      teacherRemarks: map['teacherRemarks'] ?? '',
      principalRemarks: map['principalRemarks'] ?? '',
      issueDate: (map['issueDate'] as Timestamp?)?.toDate(),
      signedBy: map['signedBy'] ?? '',
      verificationCode: map['verificationCode'] ?? '',
      verificationUrl: map['verificationUrl'] ?? '',
      pdfUrl: map['pdfUrl'] ?? '',
      attachments: List<String>.from(map['attachments'] ?? []),
    );
  }

  CertificateRequest copyWith({
    String? id,
    String? schoolId,
    String? studentId,
    String? studentName,
    String? classId,
    String? sectionId,
    String? parentId,
    String? certificateType,
    String? purpose,
    DateTime? requiredDate,
    String? remarks,
    String? status,
    DateTime? createdAt,
    String? teacherRemarks,
    String? principalRemarks,
    DateTime? issueDate,
    String? signedBy,
    String? verificationCode,
    String? verificationUrl,
    String? pdfUrl,
    List<String>? attachments,
  }) {
    return CertificateRequest(
      id: id ?? this.id,
      schoolId: schoolId ?? this.schoolId,
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      classId: classId ?? this.classId,
      sectionId: sectionId ?? this.sectionId,
      parentId: parentId ?? this.parentId,
      certificateType: certificateType ?? this.certificateType,
      purpose: purpose ?? this.purpose,
      requiredDate: requiredDate ?? this.requiredDate,
      remarks: remarks ?? this.remarks,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      teacherRemarks: teacherRemarks ?? this.teacherRemarks,
      principalRemarks: principalRemarks ?? this.principalRemarks,
      issueDate: issueDate ?? this.issueDate,
      signedBy: signedBy ?? this.signedBy,
      verificationCode: verificationCode ?? this.verificationCode,
      verificationUrl: verificationUrl ?? this.verificationUrl,
      pdfUrl: pdfUrl ?? this.pdfUrl,
      attachments: attachments ?? this.attachments,
    );
  }
}
