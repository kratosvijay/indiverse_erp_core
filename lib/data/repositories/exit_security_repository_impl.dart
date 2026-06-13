import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/student_exit_request.dart';
import '../../domain/models/gate_pass.dart';
import '../../domain/models/pickup_person.dart';
import '../../domain/models/student_exit_log.dart';
import '../../domain/models/student_reentry_log.dart';
import '../../domain/models/gate_verification.dart';
import '../../domain/models/visitor_entry.dart';
import '../../domain/repositories/exit_security_repository.dart';

class ExitSecurityRepositoryImpl implements ExitSecurityRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<void> submitExitRequest(StudentExitRequest request) async {
    await _firestore
        .collection('student_exit_requests')
        .doc(request.id)
        .set(request.toMap());
  }

  @override
  Future<void> updateExitRequestStatus(
    String id,
    String status, {
    String? approvedBy,
    String? rejectionReason,
    String? gatePassId,
    String? infoRequestedMessage,
    String? infoProvidedMessage,
  }) async {
    final Map<String, dynamic> updates = {
      'status': status,
    };
    if (approvedBy != null) {
      updates['approvedBy'] = approvedBy;
      updates['approvedAt'] = Timestamp.now();
    }
    if (rejectionReason != null) {
      updates['rejectionReason'] = rejectionReason;
      updates['rejectedAt'] = Timestamp.now();
    }
    if (gatePassId != null) {
      updates['gatePassId'] = gatePassId;
    }
    if (infoRequestedMessage != null) {
      updates['infoRequestedMessage'] = infoRequestedMessage;
    }
    if (infoProvidedMessage != null) {
      updates['infoProvidedMessage'] = infoProvidedMessage;
    }

    await _firestore.collection('student_exit_requests').doc(id).update(updates);
  }

  @override
  Future<StudentExitRequest?> getExitRequest(String id) async {
    final doc = await _firestore.collection('student_exit_requests').doc(id).get();
    if (!doc.exists || doc.data() == null) return null;
    return StudentExitRequest.fromMap(doc.data()!, doc.id);
  }

  @override
  Stream<List<StudentExitRequest>> streamExitRequests(
    String schoolId, {
    String? status,
    String? studentId,
  }) {
    Query query = _firestore
        .collection('student_exit_requests')
        .where('schoolId', isEqualTo: schoolId);

    if (status != null) {
      query = query.where('status', isEqualTo: status);
    }
    if (studentId != null) {
      query = query.where('studentId', isEqualTo: studentId);
    }

    return query.snapshots().map((snap) => snap.docs
        .map((doc) => StudentExitRequest.fromMap(doc.data() as Map<String, dynamic>, doc.id))
        .toList());
  }

  @override
  Future<void> createGatePass(GatePass pass) async {
    await _firestore.collection('gate_passes').doc(pass.id).set(pass.toMap());
  }

  @override
  Future<GatePass?> getGatePass(String id) async {
    final doc = await _firestore.collection('gate_passes').doc(id).get();
    if (!doc.exists || doc.data() == null) return null;
    return GatePass.fromMap(doc.data()!, doc.id);
  }

  @override
  Future<GatePass?> getGatePassByRequest(String requestId) async {
    final snap = await _firestore
        .collection('gate_passes')
        .where('requestId', isEqualTo: requestId)
        .limit(1)
        .get();
    if (snap.docs.isEmpty) return null;
    return GatePass.fromMap(snap.docs.first.data(), snap.docs.first.id);
  }

  @override
  Future<void> registerPickupPerson(PickupPerson person) async {
    await _firestore
        .collection('pickup_persons')
        .doc(person.id)
        .set(person.toMap());
  }

  @override
  Future<List<PickupPerson>> getPickupPersons(String schoolId, String parentId) async {
    final snap = await _firestore
        .collection('pickup_persons')
        .where('schoolId', isEqualTo: schoolId)
        .where('parentId', isEqualTo: parentId)
        .get();
    return snap.docs
        .map((doc) => PickupPerson.fromMap(doc.data(), doc.id))
        .toList();
  }

  @override
  Future<void> updatePickupPersonStatus(String id, String status) async {
    await _firestore.collection('pickup_persons').doc(id).update({'status': status});
  }

  @override
  Future<void> logStudentExit(StudentExitLog log) async {
    await _firestore.collection('student_exit_logs').doc(log.id).set(log.toMap());
  }

  @override
  Future<List<StudentExitLog>> getDailyExits(String schoolId, DateTime date) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final snap = await _firestore
        .collection('student_exit_logs')
        .where('schoolId', isEqualTo: schoolId)
        .where('exitTime', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('exitTime', isLessThan: Timestamp.fromDate(endOfDay))
        .get();

    return snap.docs
        .map((doc) => StudentExitLog.fromMap(doc.data(), doc.id))
        .toList();
  }

  @override
  Future<void> logStudentReentry(StudentReentryLog log) async {
    await _firestore.collection('student_reentry_logs').doc(log.id).set(log.toMap());
  }

  @override
  Future<void> logGateVerification(GateVerification verification) async {
    await _firestore
        .collection('gate_verifications')
        .doc(verification.id)
        .set(verification.toMap());
  }

  @override
  Future<void> recordVisitorEntry(VisitorEntry entry) async {
    await _firestore.collection('visitor_entries').doc(entry.id).set(entry.toMap());
  }

  @override
  Future<List<VisitorEntry>> getDailyVisitors(String schoolId, DateTime date) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final snap = await _firestore
        .collection('visitor_entries')
        .where('schoolId', isEqualTo: schoolId)
        .where('entryTime', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('entryTime', isLessThan: Timestamp.fromDate(endOfDay))
        .get();

    return snap.docs
        .map((doc) => VisitorEntry.fromMap(doc.data(), doc.id))
        .toList();
  }
}
