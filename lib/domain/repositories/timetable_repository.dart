import '../models/timetable_models.dart';

abstract class TimetableRepository {
  // Period Settings
  Future<void> savePeriodSettings(SchoolPeriod period);
  Future<List<SchoolPeriod>> getPeriodSettings(String schoolId);
  Future<void> deletePeriodSetting(String periodId);

  // Class Timetable Entries
  Future<void> saveTimetableEntry(ClassTimetableEntry entry);
  Future<List<ClassTimetableEntry>> getTimetableEntries(
    String schoolId, {
    String? academicYear,
    String? classId,
    String? sectionId,
    String? status, // 'draft' | 'published' | 'archived'
    String? teacherId,
  });
  Future<void> deleteTimetableEntry(String id);
  Future<void> saveTimetableEntries(List<ClassTimetableEntry> entries);

  // Versions
  Future<void> saveVersion(TimetableVersion version);
  Future<List<TimetableVersion>> getVersions(
    String schoolId, {
    String? academicYear,
    String? classId,
    String? sectionId,
  });

  // Substitutions
  Future<void> saveSubstitution(TimetableSubstitution substitution);
  Future<List<TimetableSubstitution>> getSubstitutions(
    String schoolId, {
    DateTime? date,
    String? academicYear,
  });
  Future<void> deleteSubstitution(String id);

  // Notification Logs
  Future<void> saveNotificationLog(TeacherScheduleNotification notification);
  Future<List<TeacherScheduleNotification>> getNotificationLogs(
    String schoolId, {
    String? teacherId,
  });
}
