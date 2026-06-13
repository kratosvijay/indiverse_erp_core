import 'package:cloud_firestore/cloud_firestore.dart';

class Exam {
  final String id;
  final String schoolId;
  final String name; // e.g. "Quarterly", "Half Yearly", "Annual"
  final DateTime startDate;
  final DateTime endDate;

  // Optional fields for individual subject schedules
  final String? subject;
  final String? classId;
  final String? sectionId;
  final num? maxMarks;
  final DateTime? date;

  Exam({
    required this.id,
    required this.schoolId,
    required this.name,
    required this.startDate,
    required this.endDate,
    this.subject,
    this.classId,
    this.sectionId,
    this.maxMarks,
    this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'name': name,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      if (subject != null) 'subject': subject,
      if (classId != null) 'classId': classId,
      if (sectionId != null) 'sectionId': sectionId,
      if (maxMarks != null) 'maxMarks': maxMarks,
      if (date != null) 'date': Timestamp.fromDate(date!),
    };
  }

  factory Exam.fromMap(Map<String, dynamic> map, String docId) {
    return Exam(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      name: map['name'] ?? '',
      startDate: (map['startDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endDate: (map['endDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      subject: map['subject'] as String?,
      classId: map['classId'] as String?,
      sectionId: map['sectionId'] as String?,
      maxMarks: map['maxMarks'] as num?,
      date: (map['date'] as Timestamp?)?.toDate(),
    );
  }
}
