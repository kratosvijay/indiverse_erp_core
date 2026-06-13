import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/teacher_assignment.dart';
import '../../domain/repositories/teacher_subject_assignment_repository.dart';

class TeacherSubjectAssignmentRepositoryImpl implements TeacherSubjectAssignmentRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<void> saveAssignment(TeacherAssignment assignment) async {
    await _firestore
        .collection('teacher_subject_assignments')
        .doc(assignment.id)
        .set(assignment.toMap());
  }

  @override
  Future<List<TeacherAssignment>> getAssignments(
    String schoolId, {
    String? academicYear,
    String? teacherId,
  }) async {
    Query query = _firestore
        .collection('teacher_subject_assignments')
        .where('schoolId', isEqualTo: schoolId);

    if (academicYear != null) {
      query = query.where('academicYear', isEqualTo: academicYear);
    }
    if (teacherId != null) {
      query = query.where('teacherId', isEqualTo: teacherId);
    }

    final snap = await query.get();
    return snap.docs
        .map((doc) => TeacherAssignment.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  @override
  Future<void> deleteAssignment(String id) async {
    await _firestore
        .collection('teacher_subject_assignments')
        .doc(id)
        .delete();
  }

  @override
  Future<bool> checkDuplicate(
    String schoolId,
    String teacherId,
    String subjectId,
    String classId,
    String sectionId,
    String academicYear,
  ) async {
    final snap = await _firestore
        .collection('teacher_subject_assignments')
        .where('schoolId', isEqualTo: schoolId)
        .where('teacherId', isEqualTo: teacherId)
        .where('subjectId', isEqualTo: subjectId)
        .where('classId', isEqualTo: classId)
        .where('sectionId', isEqualTo: sectionId)
        .where('academicYear', isEqualTo: academicYear)
        .limit(1)
        .get();

    return snap.docs.isNotEmpty;
  }
}
