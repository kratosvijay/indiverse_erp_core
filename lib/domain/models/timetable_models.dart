import 'package:cloud_firestore/cloud_firestore.dart';

class SchoolPeriod {
  final String id;
  final String schoolId;
  final int periodNumber;
  final String name;
  final String startTime; // Format: "HH:mm"
  final String endTime;   // Format: "HH:mm"
  final bool isBreak;

  SchoolPeriod({
    required this.id,
    required this.schoolId,
    required this.periodNumber,
    required this.name,
    required this.startTime,
    required this.endTime,
    this.isBreak = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'periodNumber': periodNumber,
      'name': name,
      'startTime': startTime,
      'endTime': endTime,
      'isBreak': isBreak,
    };
  }

  factory SchoolPeriod.fromMap(Map<String, dynamic> map, String docId) {
    return SchoolPeriod(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      periodNumber: map['periodNumber'] ?? 0,
      name: map['name'] ?? '',
      startTime: map['startTime'] ?? '',
      endTime: map['endTime'] ?? '',
      isBreak: map['isBreak'] ?? false,
    );
  }
}

class ClassTimetableEntry {
  final String id;
  final String schoolId;
  final String academicYear;
  final String classId;
  final String sectionId;
  final String day; // "Monday", "Tuesday", etc.
  final int periodNumber;
  final String startTime;
  final String endTime;
  final String subjectId;
  final String subjectName;
  final String teacherId;
  final String teacherName;
  final String roomNumber;
  final int versionNumber;
  final String status; // 'draft' | 'published' | 'archived'

  ClassTimetableEntry({
    required this.id,
    required this.schoolId,
    required this.academicYear,
    required this.classId,
    required this.sectionId,
    required this.day,
    required this.periodNumber,
    required this.startTime,
    required this.endTime,
    required this.subjectId,
    required this.subjectName,
    required this.teacherId,
    required this.teacherName,
    required this.roomNumber,
    this.versionNumber = 1,
    this.status = 'draft',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'academicYear': academicYear,
      'classId': classId,
      'sectionId': sectionId,
      'day': day,
      'periodNumber': periodNumber,
      'startTime': startTime,
      'endTime': endTime,
      'subjectId': subjectId,
      'subjectName': subjectName,
      'teacherId': teacherId,
      'teacherName': teacherName,
      'roomNumber': roomNumber,
      'versionNumber': versionNumber,
      'status': status,
    };
  }

  factory ClassTimetableEntry.fromMap(Map<String, dynamic> map, String docId) {
    return ClassTimetableEntry(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      academicYear: map['academicYear'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      day: map['day'] ?? '',
      periodNumber: map['periodNumber'] ?? 0,
      startTime: map['startTime'] ?? '',
      endTime: map['endTime'] ?? '',
      subjectId: map['subjectId'] ?? '',
      subjectName: map['subjectName'] ?? '',
      teacherId: map['teacherId'] ?? '',
      teacherName: map['teacherName'] ?? '',
      roomNumber: map['roomNumber'] ?? '',
      versionNumber: map['versionNumber'] ?? 1,
      status: map['status'] ?? 'draft',
    );
  }
}

class TimetableVersion {
  final String id;
  final String schoolId;
  final String academicYear;
  final String classId;
  final String sectionId;
  final int versionNumber;
  final String createdBy;
  final DateTime createdDate;
  final DateTime? publishedDate;
  final String status; // 'draft' | 'published' | 'archived'

  TimetableVersion({
    required this.id,
    required this.schoolId,
    required this.academicYear,
    required this.classId,
    required this.sectionId,
    required this.versionNumber,
    required this.createdBy,
    required this.createdDate,
    this.publishedDate,
    this.status = 'draft',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'academicYear': academicYear,
      'classId': classId,
      'sectionId': sectionId,
      'versionNumber': versionNumber,
      'createdBy': createdBy,
      'createdDate': Timestamp.fromDate(createdDate),
      'publishedDate': publishedDate != null ? Timestamp.fromDate(publishedDate!) : null,
      'status': status,
    };
  }

  factory TimetableVersion.fromMap(Map<String, dynamic> map, String docId) {
    return TimetableVersion(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      academicYear: map['academicYear'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      versionNumber: map['versionNumber'] ?? 1,
      createdBy: map['createdBy'] ?? '',
      createdDate: (map['createdDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      publishedDate: (map['publishedDate'] as Timestamp?)?.toDate(),
      status: map['status'] ?? 'draft',
    );
  }
}

class TimetableSubstitution {
  final String id;
  final String schoolId;
  final DateTime date;
  final int periodNumber;
  final String classId;
  final String sectionId;
  final String originalTeacherId;
  final String originalTeacherName;
  final String substituteTeacherId;
  final String substituteTeacherName;
  final String subjectId;
  final String subjectName;
  final String reason;
  final String academicYear;

  TimetableSubstitution({
    required this.id,
    required this.schoolId,
    required this.date,
    required this.periodNumber,
    required this.classId,
    required this.sectionId,
    required this.originalTeacherId,
    required this.originalTeacherName,
    required this.substituteTeacherId,
    required this.substituteTeacherName,
    required this.subjectId,
    required this.subjectName,
    required this.reason,
    required this.academicYear,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'date': Timestamp.fromDate(date),
      'periodNumber': periodNumber,
      'classId': classId,
      'sectionId': sectionId,
      'originalTeacherId': originalTeacherId,
      'originalTeacherName': originalTeacherName,
      'substituteTeacherId': substituteTeacherId,
      'substituteTeacherName': substituteTeacherName,
      'subjectId': subjectId,
      'subjectName': subjectName,
      'reason': reason,
      'academicYear': academicYear,
    };
  }

  factory TimetableSubstitution.fromMap(Map<String, dynamic> map, String docId) {
    return TimetableSubstitution(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      date: (map['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      periodNumber: map['periodNumber'] ?? 0,
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      originalTeacherId: map['originalTeacherId'] ?? '',
      originalTeacherName: map['originalTeacherName'] ?? '',
      substituteTeacherId: map['substituteTeacherId'] ?? '',
      substituteTeacherName: map['substituteTeacherName'] ?? '',
      subjectId: map['subjectId'] ?? '',
      subjectName: map['subjectName'] ?? '',
      reason: map['reason'] ?? '',
      academicYear: map['academicYear'] ?? '',
    );
  }
}

class TeacherScheduleNotification {
  final String id;
  final String schoolId;
  final String teacherId;
  final String type; // 'upcoming_15' | 'upcoming_5' | 'started' | 'daily_morning'
  final DateTime scheduledFor;
  final String status; // 'pending' | 'sent' | 'failed'
  final String title;
  final String body;

  TeacherScheduleNotification({
    required this.id,
    required this.schoolId,
    required this.teacherId,
    required this.type,
    required this.scheduledFor,
    this.status = 'pending',
    required this.title,
    required this.body,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'teacherId': teacherId,
      'type': type,
      'scheduledFor': Timestamp.fromDate(scheduledFor),
      'status': status,
      'title': title,
      'body': body,
    };
  }

  factory TeacherScheduleNotification.fromMap(Map<String, dynamic> map, String docId) {
    return TeacherScheduleNotification(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      teacherId: map['teacherId'] ?? '',
      type: map['type'] ?? '',
      scheduledFor: (map['scheduledFor'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: map['status'] ?? 'pending',
      title: map['title'] ?? '',
      body: map['body'] ?? '',
    );
  }
}
