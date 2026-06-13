import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/class_teacher_assignment.dart';
import '../../domain/models/class_teacher_report.dart';
import '../../domain/models/class_teacher_note.dart';
import '../../domain/models/class_teacher_announcement.dart';
import '../../domain/repositories/class_teacher_repository.dart';

class ClassTeacherRepositoryImpl implements ClassTeacherRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<void> assignClassTeacher(ClassTeacherAssignment assignment) async {
    // 1. Check if there is already an active assignment for this class + section + academic year
    final activeAssignment = await getActiveAssignmentForClass(
      assignment.schoolId,
      assignment.classId,
      assignment.sectionId,
      assignment.academicYear,
    );

    if (activeAssignment != null) {
      throw Exception('This class and section already has an active class teacher for the selected academic year.');
    }

    // 2. Validate teacher assignment limit based on school settings
    final isAllowed = await checkTeacherAssignmentLimit(assignment.schoolId, assignment.teacherId);
    if (!isAllowed) {
      throw Exception('This teacher already has another class assignment, and school settings restrict teachers to one class assignment.');
    }

    // 3. Save assignment
    await _firestore
        .collection('class_teacher_assignments')
        .doc(assignment.assignmentId)
        .set(assignment.toMap());
  }

  @override
  Future<List<ClassTeacherAssignment>> getAssignments(
    String schoolId, {
    String? academicYear,
    String? teacherId,
  }) async {
    Query query = _firestore
        .collection('class_teacher_assignments')
        .where('schoolId', isEqualTo: schoolId);

    if (academicYear != null) {
      query = query.where('academicYear', isEqualTo: academicYear);
    }
    if (teacherId != null) {
      query = query.where('teacherId', isEqualTo: teacherId);
    }

    final snap = await query.get();
    return snap.docs
        .map((doc) => ClassTeacherAssignment.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList();
  }

  @override
  Future<ClassTeacherAssignment?> getActiveAssignmentForClass(
    String schoolId,
    String classId,
    String sectionId,
    String academicYear,
  ) async {
    final snap = await _firestore
        .collection('class_teacher_assignments')
        .where('schoolId', isEqualTo: schoolId)
        .where('classId', isEqualTo: classId)
        .where('sectionId', isEqualTo: sectionId)
        .where('academicYear', isEqualTo: academicYear)
        .where('status', isEqualTo: 'active')
        .limit(1)
        .get();

    if (snap.docs.isEmpty) return null;
    return ClassTeacherAssignment.fromMap(snap.docs.first.data(), snap.docs.first.id);
  }

  @override
  Future<void> deactivateAssignment(String assignmentId) async {
    await _firestore
        .collection('class_teacher_assignments')
        .doc(assignmentId)
        .update({'status': 'inactive'});
  }

  @override
  Future<bool> checkTeacherAssignmentLimit(String schoolId, String teacherId) async {
    // Check school settings for teacher assignment limit
    bool allowMultiple = true;
    try {
      final settingsDoc = await _firestore
          .collection('schools')
          .doc(schoolId)
          .collection('settings')
          .doc('class_teacher_settings')
          .get();

      if (settingsDoc.exists && settingsDoc.data() != null) {
        allowMultiple = settingsDoc.data()?['allowMultipleClassesPerTeacher'] ?? true;
      }
    } catch (_) {
      // Fallback to true if document/collection doesn't exist
      allowMultiple = true;
    }

    if (allowMultiple) return true;

    // If not allowed to have multiple, check if they already have an active assignment
    final activeAssignments = await _firestore
        .collection('class_teacher_assignments')
        .where('schoolId', isEqualTo: schoolId)
        .where('teacherId', isEqualTo: teacherId)
        .where('status', isEqualTo: 'active')
        .limit(1)
        .get();

    return activeAssignments.docs.isEmpty;
  }

  // Reports
  @override
  Future<void> saveReport(ClassTeacherReport report) async {
    await _firestore
        .collection('class_teacher_reports')
        .doc(report.id)
        .set(report.toMap());
  }

  @override
  Future<List<ClassTeacherReport>> getReports(String schoolId, String classId, String sectionId) async {
    final snap = await _firestore
        .collection('class_teacher_reports')
        .where('schoolId', isEqualTo: schoolId)
        .where('classId', isEqualTo: classId)
        .where('sectionId', isEqualTo: sectionId)
        .orderBy('createdAt', descending: true)
        .get();

    return snap.docs
        .map((doc) => ClassTeacherReport.fromMap(doc.data(), doc.id))
        .toList();
  }

  // Notes
  @override
  Future<void> saveNote(ClassTeacherNote note) async {
    await _firestore
        .collection('class_teacher_notes')
        .doc(note.id)
        .set(note.toMap());
  }

  @override
  Future<List<ClassTeacherNote>> getNotesForStudent(String schoolId, String studentId) async {
    final snap = await _firestore
        .collection('class_teacher_notes')
        .where('schoolId', isEqualTo: schoolId)
        .where('studentId', isEqualTo: studentId)
        .orderBy('createdAt', descending: true)
        .get();

    return snap.docs
        .map((doc) => ClassTeacherNote.fromMap(doc.data(), doc.id))
        .toList();
  }

  // Announcements
  @override
  Future<void> sendAnnouncement(ClassTeacherAnnouncement announcement) async {
    await _firestore
        .collection('class_teacher_announcements')
        .doc(announcement.id)
        .set(announcement.toMap());
  }

  @override
  Future<List<ClassTeacherAnnouncement>> getAnnouncements(String schoolId, String classId, String sectionId) async {
    final snap = await _firestore
        .collection('class_teacher_announcements')
        .where('schoolId', isEqualTo: schoolId)
        .where('classId', isEqualTo: classId)
        .where('sectionId', isEqualTo: sectionId)
        .orderBy('sentAt', descending: true)
        .get();

    return snap.docs
        .map((doc) => ClassTeacherAnnouncement.fromMap(doc.data(), doc.id))
        .toList();
  }
}
