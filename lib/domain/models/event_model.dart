import 'package:cloud_firestore/cloud_firestore.dart';

class EventModel {
  final String id;
  final String schoolId;
  final String title;
  final String description;
  final DateTime startDate;
  final DateTime endDate;
  final bool isHoliday;
  final DateTime createdAt;

  EventModel({
    required this.id,
    required this.schoolId,
    required this.title,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.isHoliday,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'title': title,
      'description': description,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'isHoliday': isHoliday,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory EventModel.fromMap(Map<String, dynamic> map, String docId) {
    return EventModel(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      title: map['name'] ?? map['title'] ?? '', // Handle name or title fields
      description: map['description'] ?? '',
      startDate: (map['startDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endDate: (map['endDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isHoliday: map['isHoliday'] ?? false,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
