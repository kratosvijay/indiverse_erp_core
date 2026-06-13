import '../models/teacher_assignment.dart';

abstract class TeacherSubjectAssignmentRepository {
  Future<void> saveAssignment(TeacherAssignment assignment);
  
  Future<List<TeacherAssignment>> getAssignments(
    String schoolId, {
    String? academicYear,
    String? teacherId,
  });
  
  Future<void> deleteAssignment(String id);
  
  Future<bool> checkDuplicate(
    String schoolId,
    String teacherId,
    String subjectId,
    String classId,
    String sectionId,
    String academicYear,
  );
}
