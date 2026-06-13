import '../models/student_exit_request.dart';
import '../models/gate_pass.dart';
import '../models/pickup_person.dart';
import '../models/student_exit_log.dart';
import '../models/student_reentry_log.dart';
import '../models/gate_verification.dart';
import '../models/visitor_entry.dart';

abstract class ExitSecurityRepository {
  Future<void> submitExitRequest(StudentExitRequest request);
  Future<void> updateExitRequestStatus(
    String id,
    String status, {
    String? approvedBy,
    String? rejectionReason,
    String? gatePassId,
    String? infoRequestedMessage,
    String? infoProvidedMessage,
  });
  Future<StudentExitRequest?> getExitRequest(String id);
  Stream<List<StudentExitRequest>> streamExitRequests(
    String schoolId, {
    String? status,
    String? studentId,
  });
  Future<void> createGatePass(GatePass pass);
  Future<GatePass?> getGatePass(String id);
  Future<GatePass?> getGatePassByRequest(String requestId);
  Future<void> registerPickupPerson(PickupPerson person);
  Future<List<PickupPerson>> getPickupPersons(String schoolId, String parentId);
  Future<void> updatePickupPersonStatus(String id, String status);
  Future<void> logStudentExit(StudentExitLog log);
  Future<List<StudentExitLog>> getDailyExits(String schoolId, DateTime date);
  Future<void> logStudentReentry(StudentReentryLog log);
  Future<void> logGateVerification(GateVerification verification);
  Future<void> recordVisitorEntry(VisitorEntry entry);
  Future<List<VisitorEntry>> getDailyVisitors(String schoolId, DateTime date);
}
