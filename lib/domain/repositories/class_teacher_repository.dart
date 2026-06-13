import '../models/class_teacher_assignment.dart';
import '../models/class_teacher_report.dart';
import '../models/class_teacher_note.dart';
import '../models/class_teacher_announcement.dart';

abstract class ClassTeacherRepository {
  // Assignments
  Future<void> assignClassTeacher(ClassTeacherAssignment assignment);
  Future<List<ClassTeacherAssignment>> getAssignments(
    String schoolId, {
    String? academicYear,
    String? teacherId,
  });
  Future<ClassTeacherAssignment?> getActiveAssignmentForClass(
    String schoolId,
    String classId,
    String sectionId,
    String academicYear,
  );
  Future<void> deactivateAssignment(String assignmentId);
  Future<bool> checkTeacherAssignmentLimit(String schoolId, String teacherId);

  // Reports
  Future<void> saveReport(ClassTeacherReport report);
  Future<List<ClassTeacherReport>> getReports(String schoolId, String classId, String sectionId);

  // Notes
  Future<void> saveNote(ClassTeacherNote note);
  Future<List<ClassTeacherNote>> getNotesForStudent(String schoolId, String studentId);

  // Announcements
  Future<void> sendAnnouncement(ClassTeacherAnnouncement announcement);
  Future<List<ClassTeacherAnnouncement>> getAnnouncements(String schoolId, String classId, String sectionId);
}
