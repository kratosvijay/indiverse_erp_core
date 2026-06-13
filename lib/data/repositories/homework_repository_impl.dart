import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/homework.dart';
import '../../domain/models/homework_assignment.dart';
import '../../domain/models/homework_completion.dart';
import '../../domain/repositories/homework_repository.dart';

class HomeworkRepositoryImpl implements HomeworkRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<void> createHomework(Homework homework) async {
    // Write to standard 'homeworks' collection
    await _firestore
        .collection('homeworks')
        .doc(homework.id)
        .set(homework.toMap());
  }

  @override
  Future<void> deleteHomework(String homeworkId) async {
    // Delete main record
    await _firestore.collection('homeworks').doc(homeworkId).delete();

    // Clean up student assignments
    final assignmentsSnap = await _firestore
        .collection('homework_assignments')
        .where('homeworkId', isEqualTo: homeworkId)
        .get();
    
    final batch = _firestore.batch();
    for (var doc in assignmentsSnap.docs) {
      batch.delete(doc.reference);
      // Delete completion
      final completionRef = _firestore.collection('homework_completion').doc(doc.id);
      batch.delete(completionRef);
    }
    await batch.commit();
  }

  @override
  Future<List<Homework>> getHomeworks(String schoolId, {String? classId, String? sectionId}) async {
    Query query = _firestore
        .collection('homeworks')
        .where('schoolId', isEqualTo: schoolId);

    if (classId != null) {
      query = query.where('classId', isEqualTo: classId);
    }
    if (sectionId != null) {
      query = query.where('sectionId', isEqualTo: sectionId);
    }

    final snap = await query.get();
    return snap.docs
        .map((doc) => Homework.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  @override
  Future<void> assignHomeworkToStudents(List<HomeworkAssignment> assignments) async {
    final batch = _firestore.batch();
    for (var assignment in assignments) {
      final docRef = _firestore.collection('homework_assignments').doc(assignment.id);
      batch.set(docRef, assignment.toMap());
    }
    await batch.commit();
  }

  @override
  Stream<List<HomeworkAssignment>> streamStudentAssignments(String schoolId, String studentId) {
    return _firestore
        .collection('homework_assignments')
        .where('schoolId', isEqualTo: schoolId)
        .where('studentId', isEqualTo: studentId)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => HomeworkAssignment.fromMap(doc.data(), doc.id))
            .toList());
  }

  @override
  Future<void> submitHomeworkCompletion(HomeworkCompletion completion, String assignmentStatus) async {
    final batch = _firestore.batch();

    // 1. Write/Update completion details
    final completionRef = _firestore.collection('homework_completion').doc(completion.id);
    batch.set(completionRef, completion.toMap(), SetOptions(merge: true));

    // 2. Update status in assignment
    final assignmentRef = _firestore.collection('homework_assignments').doc(completion.id);
    batch.update(assignmentRef, {
      'status': assignmentStatus,
    });

    await batch.commit();
  }

  @override
  Future<HomeworkCompletion?> getHomeworkCompletion(String assignmentId) async {
    final doc = await _firestore.collection('homework_completion').doc(assignmentId).get();
    if (!doc.exists || doc.data() == null) return null;
    return HomeworkCompletion.fromMap(doc.data()!, doc.id);
  }

  @override
  Stream<List<HomeworkAssignment>> streamClassAssignments(String schoolId, String classId, String sectionId) {
    return _firestore
        .collection('homework_assignments')
        .where('schoolId', isEqualTo: schoolId)
        .where('classId', isEqualTo: classId)
        .where('sectionId', isEqualTo: sectionId)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => HomeworkAssignment.fromMap(doc.data(), doc.id))
            .toList());
  }

  @override
  Stream<List<HomeworkCompletion>> streamClassCompletions(String schoolId, String classId, String sectionId) {
    return _firestore
        .collection('homework_completion')
        .where('schoolId', isEqualTo: schoolId)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => HomeworkCompletion.fromMap(doc.data(), doc.id))
            .toList());
  }
}
