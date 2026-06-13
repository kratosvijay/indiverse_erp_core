import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/timetable_models.dart';
import '../../domain/repositories/timetable_repository.dart';

class TimetableRepositoryImpl implements TimetableRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Period Settings
  @override
  Future<void> savePeriodSettings(SchoolPeriod period) async {
    await _db.collection('school_periods').doc(period.id).set(period.toMap());
  }

  @override
  Future<List<SchoolPeriod>> getPeriodSettings(String schoolId) async {
    final snap = await _db
        .collection('school_periods')
        .where('schoolId', isEqualTo: schoolId)
        .get();
    
    final list = snap.docs
        .map((doc) => SchoolPeriod.fromMap(doc.data(), doc.id))
        .toList();
    
    // Sort by period number
    list.sort((a, b) => a.periodNumber.compareTo(b.periodNumber));
    return list;
  }

  @override
  Future<void> deletePeriodSetting(String periodId) async {
    await _db.collection('school_periods').doc(periodId).delete();
  }

  // Class Timetable Entries
  @override
  Future<void> saveTimetableEntry(ClassTimetableEntry entry) async {
    await _db.collection('class_timetables').doc(entry.id).set(entry.toMap());
  }

  @override
  Future<void> saveTimetableEntries(List<ClassTimetableEntry> entries) async {
    final batch = _db.batch();
    for (var entry in entries) {
      final ref = _db.collection('class_timetables').doc(entry.id);
      batch.set(ref, entry.toMap());
    }
    await batch.commit();
  }

  @override
  Future<List<ClassTimetableEntry>> getTimetableEntries(
    String schoolId, {
    String? academicYear,
    String? classId,
    String? sectionId,
    String? status,
    String? teacherId,
  }) async {
    Query query = _db.collection('class_timetables').where('schoolId', isEqualTo: schoolId);

    if (academicYear != null) {
      query = query.where('academicYear', isEqualTo: academicYear);
    }
    if (classId != null) {
      query = query.where('classId', isEqualTo: classId);
    }
    if (sectionId != null) {
      query = query.where('sectionId', isEqualTo: sectionId);
    }
    if (status != null) {
      query = query.where('status', isEqualTo: status);
    }
    if (teacherId != null) {
      query = query.where('teacherId', isEqualTo: teacherId);
    }

    final snap = await query.get();
    return snap.docs
        .map((doc) => ClassTimetableEntry.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  @override
  Future<void> deleteTimetableEntry(String id) async {
    await _db.collection('class_timetables').doc(id).delete();
  }

  // Versions
  @override
  Future<void> saveVersion(TimetableVersion version) async {
    await _db.collection('timetable_versions').doc(version.id).set(version.toMap());
  }

  @override
  Future<List<TimetableVersion>> getVersions(
    String schoolId, {
    String? academicYear,
    String? classId,
    String? sectionId,
  }) async {
    Query query = _db.collection('timetable_versions').where('schoolId', isEqualTo: schoolId);

    if (academicYear != null) {
      query = query.where('academicYear', isEqualTo: academicYear);
    }
    if (classId != null) {
      query = query.where('classId', isEqualTo: classId);
    }
    if (sectionId != null) {
      query = query.where('sectionId', isEqualTo: sectionId);
    }

    final snap = await query.get();
    final list = snap.docs
        .map((doc) => TimetableVersion.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();

    list.sort((a, b) => b.versionNumber.compareTo(a.versionNumber));
    return list;
  }

  // Substitutions
  @override
  Future<void> saveSubstitution(TimetableSubstitution substitution) async {
    await _db
        .collection('timetable_substitutions')
        .doc(substitution.id)
        .set(substitution.toMap());
  }

  @override
  Future<List<TimetableSubstitution>> getSubstitutions(
    String schoolId, {
    DateTime? date,
    String? academicYear,
  }) async {
    Query query = _db.collection('timetable_substitutions').where('schoolId', isEqualTo: schoolId);

    if (academicYear != null) {
      query = query.where('academicYear', isEqualTo: academicYear);
    }

    final snap = await query.get();
    var list = snap.docs
        .map((doc) => TimetableSubstitution.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();

    if (date != null) {
      final dateStr = date.toIso8601String().substring(0, 10);
      list = list.where((sub) {
        final subDateStr = sub.date.toIso8601String().substring(0, 10);
        return subDateStr == dateStr;
      }).toList();
    }

    return list;
  }

  @override
  Future<void> deleteSubstitution(String id) async {
    await _db.collection('timetable_substitutions').doc(id).delete();
  }

  // Notification Logs
  @override
  Future<void> saveNotificationLog(TeacherScheduleNotification notification) async {
    await _db
        .collection('teacher_schedule_notifications')
        .doc(notification.id)
        .set(notification.toMap());
  }

  @override
  Future<List<TeacherScheduleNotification>> getNotificationLogs(
    String schoolId, {
    String? teacherId,
  }) async {
    Query query = _db
        .collection('teacher_schedule_notifications')
        .where('schoolId', isEqualTo: schoolId);

    if (teacherId != null) {
      query = query.where('teacherId', isEqualTo: teacherId);
    }

    final snap = await query.get();
    return snap.docs
        .map((doc) => TeacherScheduleNotification.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }
}
