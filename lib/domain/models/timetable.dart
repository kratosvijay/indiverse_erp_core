class Period {
  final String day; // "Monday", "Tuesday", etc.
  final int periodNumber;
  final String subjectId;
  final String teacherId;
  final String startTime; // "08:30"
  final String endTime; // "09:15"

  Period({
    required this.day,
    required this.periodNumber,
    required this.subjectId,
    required this.teacherId,
    required this.startTime,
    required this.endTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'day': day,
      'periodNumber': periodNumber,
      'subjectId': subjectId,
      'teacherId': teacherId,
      'startTime': startTime,
      'endTime': endTime,
    };
  }

  factory Period.fromMap(Map<String, dynamic> map) {
    return Period(
      day: map['day'] ?? '',
      periodNumber: map['periodNumber'] ?? 0,
      subjectId: map['subjectId'] ?? '',
      teacherId: map['teacherId'] ?? '',
      startTime: map['startTime'] ?? '',
      endTime: map['endTime'] ?? '',
    );
  }
}

class Timetable {
  final String id;
  final String schoolId;
  final String classId;
  final String sectionId;
  final List<Period> periods;

  Timetable({
    required this.id,
    required this.schoolId,
    required this.classId,
    required this.sectionId,
    required this.periods,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'classId': classId,
      'sectionId': sectionId,
      'periods': periods.map((e) => e.toMap()).toList(),
    };
  }

  factory Timetable.fromMap(Map<String, dynamic> map, String docId) {
    return Timetable(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      periods: List<Period>.from(
        (map['periods'] as List?)?.map((e) => Period.fromMap(Map<String, dynamic>.from(e))) ?? [],
      ),
    );
  }
}
