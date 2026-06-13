import '../models/homework.dart';
import '../models/homework_assignment.dart';
import '../models/homework_completion.dart';

abstract class HomeworkRepository {
  Future<void> createHomework(Homework homework);
  Future<void> deleteHomework(String homeworkId);
  Future<List<Homework>> getHomeworks(String schoolId, {String? classId, String? sectionId});
  Future<void> assignHomeworkToStudents(List<HomeworkAssignment> assignments);
  Stream<List<HomeworkAssignment>> streamStudentAssignments(String schoolId, String studentId);
  Future<void> submitHomeworkCompletion(HomeworkCompletion completion, String assignmentStatus);
  Future<HomeworkCompletion?> getHomeworkCompletion(String assignmentId);
  
  // Streams for class teacher / principal monitoring
  Stream<List<HomeworkAssignment>> streamClassAssignments(String schoolId, String classId, String sectionId);
  Stream<List<HomeworkCompletion>> streamClassCompletions(String schoolId, String classId, String sectionId);
}
