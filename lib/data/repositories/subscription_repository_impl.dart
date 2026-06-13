import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/subscription_model.dart';
import '../../domain/models/invoice_model.dart';
import '../../domain/models/pricing_config.dart';
import '../../domain/repositories/subscription_repository.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<SubscriptionModel?> getSubscription(String schoolId) async {
    final doc = await _firestore
        .collection('schools')
        .doc(schoolId)
        .collection('subscription')
        .doc('current')
        .get();
    
    if (!doc.exists || doc.data() == null) return null;
    return SubscriptionModel.fromMap(doc.data()!);
  }

  @override
  Future<void> saveSubscription(SubscriptionModel subscription) async {
    await _firestore
        .collection('schools')
        .doc(subscription.schoolId)
        .collection('subscription')
        .doc('current')
        .set(subscription.toMap(), SetOptions(merge: true));
  }

  @override
  Future<List<InvoiceModel>> getInvoices(String schoolId) async {
    final snap = await _firestore
        .collection('schools')
        .doc(schoolId)
        .collection('invoices')
        .orderBy('createdAt', descending: true)
        .get();

    return snap.docs
        .map((doc) => InvoiceModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  @override
  Future<void> saveInvoice(String schoolId, InvoiceModel invoice) async {
    await _firestore
        .collection('schools')
        .doc(schoolId)
        .collection('invoices')
        .doc(invoice.id)
        .set(invoice.toMap(), SetOptions(merge: true));
  }

  @override
  Future<PricingConfig> getPricingConfig() async {
    final doc = await _firestore
        .collection('system_configs')
        .doc('pricing')
        .get();

    if (!doc.exists || doc.data() == null) {
      // Return default configuration
      return PricingConfig(
        platformFee: 1000.0,
        perStudentRate: 10.0,
        effectiveDate: DateTime.now(),
      );
    }
    return PricingConfig.fromMap(doc.data()!);
  }

  @override
  Future<void> updatePricingConfig(PricingConfig config) async {
    await _firestore
        .collection('system_configs')
        .doc('pricing')
        .set(config.toMap(), SetOptions(merge: true));
  }

  @override
  Future<int> getActiveStudentsCount(String schoolId) async {
    final snap = await _firestore
        .collection('students')
        .where('schoolId', isEqualTo: schoolId)
        .where('isActive', isEqualTo: true)
        .count()
        .get();
    return snap.count ?? 0;
  }

  @override
  Future<int> getActiveTeachersCount(String schoolId) async {
    final snap = await _firestore
        .collection('users')
        .where('schoolId', isEqualTo: schoolId)
        .where('role', isEqualTo: 'teacher')
        .where('isTerminated', isEqualTo: false)
        .count()
        .get();
    return snap.count ?? 0;
  }

  @override
  Future<int> getActiveDriversCount(String schoolId) async {
    final snap = await _firestore
        .collection('users')
        .where('schoolId', isEqualTo: schoolId)
        .where('role', isEqualTo: 'driver')
        .where('isTerminated', isEqualTo: false)
        .count()
        .get();
    return snap.count ?? 0;
  }

  @override
  Future<int> getActiveGatekeepersCount(String schoolId) async {
    final snap = await _firestore
        .collection('users')
        .where('schoolId', isEqualTo: schoolId)
        .where('role', isEqualTo: 'gate_keeper')
        .where('isTerminated', isEqualTo: false)
        .count()
        .get();
    return snap.count ?? 0;
  }

  @override
  Future<int> getActiveParentsCount(String schoolId) async {
    final snap = await _firestore
        .collection('users')
        .where('schoolId', isEqualTo: schoolId)
        .where('role', isEqualTo: 'parent')
        .where('isTerminated', isEqualTo: false)
        .count()
        .get();
    return snap.count ?? 0;
  }

  @override
  Stream<SubscriptionModel?> streamSubscription(String schoolId) {
    return _firestore
        .collection('schools')
        .doc(schoolId)
        .collection('subscription')
        .doc('current')
        .snapshots()
        .map((doc) {
          if (!doc.exists || doc.data() == null) return null;
          return SubscriptionModel.fromMap(doc.data()!);
        });
  }

  @override
  Stream<List<InvoiceModel>> streamInvoices(String schoolId) {
    return _firestore
        .collection('schools')
        .doc(schoolId)
        .collection('invoices')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => InvoiceModel.fromMap(doc.data(), doc.id))
            .toList());
  }
}
