import 'package:cloud_firestore/cloud_firestore.dart';

/// Core Firestore service for Indiverse ERP.
///
/// All data is stored under the multi-tenant path:
///   organizations/{orgId}/branches/{branchId}/{collection}
///
/// Global collections (users, organizations) remain at root level.
class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ═══════════════════════════════════════════════════════════
  // PATH BUILDERS
  // ═══════════════════════════════════════════════════════════

  /// Root-level collection (users, organizations)
  CollectionReference<Map<String, dynamic>> rootCollection(String collection) {
    return _firestore.collection(collection);
  }

  /// Branch-scoped collection path:
  /// organizations/{orgId}/branches/{branchId}/{collection}
  CollectionReference<Map<String, dynamic>> branchCollection({
    required String organizationId,
    required String branchId,
    required String collection,
  }) {
    return _firestore
        .collection('organizations')
        .doc(organizationId)
        .collection('branches')
        .doc(branchId)
        .collection(collection);
  }

  /// Branch document reference
  DocumentReference<Map<String, dynamic>> branchDocument({
    required String organizationId,
    required String branchId,
  }) {
    return _firestore
        .collection('organizations')
        .doc(organizationId)
        .collection('branches')
        .doc(branchId);
  }

  /// Organization document reference
  DocumentReference<Map<String, dynamic>> organizationDocument(String organizationId) {
    return _firestore.collection('organizations').doc(organizationId);
  }

  // ═══════════════════════════════════════════════════════════
  // ROOT-LEVEL CRUD (users, organizations)
  // ═══════════════════════════════════════════════════════════

  Future<void> createDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  }) async {
    await rootCollection(collection).doc(id).set(data);
  }

  Future<void> updateDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  }) async {
    await rootCollection(collection).doc(id).update(data);
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument({
    required String collection,
    required String id,
  }) async {
    return await rootCollection(collection).doc(id).get();
  }

  Future<void> deleteDocument({
    required String collection,
    required String id,
  }) async {
    await rootCollection(collection).doc(id).delete();
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> streamDocument({
    required String collection,
    required String id,
  }) {
    return rootCollection(collection).doc(id).snapshots();
  }

  // ═══════════════════════════════════════════════════════════
  // BRANCH-SCOPED CRUD
  // ═══════════════════════════════════════════════════════════

  Future<void> createBranchDocument({
    required String organizationId,
    required String branchId,
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  }) async {
    await branchCollection(
      organizationId: organizationId,
      branchId: branchId,
      collection: collection,
    ).doc(id).set(data);
  }

  Future<void> updateBranchDocument({
    required String organizationId,
    required String branchId,
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  }) async {
    await branchCollection(
      organizationId: organizationId,
      branchId: branchId,
      collection: collection,
    ).doc(id).update(data);
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> getBranchDocument({
    required String organizationId,
    required String branchId,
    required String collection,
    required String id,
  }) async {
    return await branchCollection(
      organizationId: organizationId,
      branchId: branchId,
      collection: collection,
    ).doc(id).get();
  }

  Future<void> deleteBranchDocument({
    required String organizationId,
    required String branchId,
    required String collection,
    required String id,
  }) async {
    await branchCollection(
      organizationId: organizationId,
      branchId: branchId,
      collection: collection,
    ).doc(id).delete();
  }

  // ═══════════════════════════════════════════════════════════
  // BRANCH-SCOPED STREAMS
  // ═══════════════════════════════════════════════════════════

  Stream<QuerySnapshot<Map<String, dynamic>>> streamBranchCollection({
    required String organizationId,
    required String branchId,
    required String collection,
    Map<String, dynamic>? whereFilters,
    String? orderByField,
    bool descending = false,
  }) {
    Query<Map<String, dynamic>> query = branchCollection(
      organizationId: organizationId,
      branchId: branchId,
      collection: collection,
    );

    if (whereFilters != null) {
      whereFilters.forEach((key, value) {
        if (value != null) {
          query = query.where(key, isEqualTo: value);
        }
      });
    }

    if (orderByField != null) {
      query = query.orderBy(orderByField, descending: descending);
    }

    return query.snapshots();
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> streamBranchDocument({
    required String organizationId,
    required String branchId,
    required String collection,
    required String id,
  }) {
    return branchCollection(
      organizationId: organizationId,
      branchId: branchId,
      collection: collection,
    ).doc(id).snapshots();
  }

  // ═══════════════════════════════════════════════════════════
  // BRANCH-SCOPED PAGINATED QUERY
  // ═══════════════════════════════════════════════════════════

  Future<QuerySnapshot<Map<String, dynamic>>> getPaginatedBranch({
    required String organizationId,
    required String branchId,
    required String collection,
    int limit = 20,
    DocumentSnapshot? startAfterDoc,
    String? orderByField,
    bool descending = false,
    Map<String, dynamic>? whereFilters,
  }) async {
    Query<Map<String, dynamic>> query = branchCollection(
      organizationId: organizationId,
      branchId: branchId,
      collection: collection,
    );

    if (whereFilters != null) {
      whereFilters.forEach((key, value) {
        if (value != null) {
          query = query.where(key, isEqualTo: value);
        }
      });
    }

    if (orderByField != null) {
      query = query.orderBy(orderByField, descending: descending);
    }

    if (startAfterDoc != null) {
      query = query.startAfterDocument(startAfterDoc);
    }

    return await query.limit(limit).get();
  }

  // ═══════════════════════════════════════════════════════════
  // BATCH OPERATIONS
  // ═══════════════════════════════════════════════════════════

  Future<void> runBatchWrite(List<Map<String, dynamic>> operations) async {
    final batch = _firestore.batch();
    for (final op in operations) {
      final ref = op['ref'] as DocumentReference;
      final type = op['type'] as String; // set | update | delete
      final data = op['data'] as Map<String, dynamic>?;
      if (type == 'set' && data != null) {
        batch.set(ref, data);
      } else if (type == 'update' && data != null) {
        batch.update(ref, data);
      } else if (type == 'delete') {
        batch.delete(ref);
      }
    }
    await batch.commit();
  }

  // ═══════════════════════════════════════════════════════════
  // TRANSACTION SUPPORT
  // ═══════════════════════════════════════════════════════════

  Future<T> runTransaction<T>(Future<T> Function(Transaction) transactionHandler) async {
    return await _firestore.runTransaction(transactionHandler);
  }

  // ═══════════════════════════════════════════════════════════
  // UNIQUE ID COUNTERS (GLOBAL)
  // ═══════════════════════════════════════════════════════════

  Future<String> generateNextUniqueId(String prefix) async {
    final counterRef = _firestore.collection('counters').doc(prefix);
    return await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(counterRef);
      int nextVal = 1;
      if (snapshot.exists && snapshot.data() != null) {
        final data = snapshot.data()!;
        final currentVal = data['currentValue'] as int? ?? 0;
        nextVal = currentVal + 1;
      }
      transaction.set(counterRef, {'currentValue': nextVal});
      
      if (nextVal < 100000) {
        return '$prefix${nextVal.toString().padLeft(5, '0')}';
      } else {
        return '$prefix$nextVal';
      }
    });
  }

  Future<String> peekNextUniqueId(String prefix) async {
    final counterRef = _firestore.collection('counters').doc(prefix);
    final doc = await counterRef.get();
    int nextVal = 1;
    if (doc.exists && doc.data() != null) {
      final data = doc.data()!;
      final currentVal = data['currentValue'] as int? ?? 0;
      nextVal = currentVal + 1;
    }
    if (nextVal < 100000) {
      return '$prefix${nextVal.toString().padLeft(5, '0')}';
    } else {
      return '$prefix$nextVal';
    }
  }

  // ═══════════════════════════════════════════════════════════
  // LEGACY COMPATIBILITY (schoolId-based queries)
  // Used during migration period only — prefer branch-scoped methods.
  // ═══════════════════════════════════════════════════════════

  Future<QuerySnapshot<Map<String, dynamic>>> getPaginated({
    required String collection,
    required String schoolId,
    int limit = 20,
    DocumentSnapshot? startAfterDoc,
    String? orderByField,
    bool descending = false,
    Map<String, dynamic>? whereFilters,
  }) async {
    Query<Map<String, dynamic>> query = rootCollection(collection)
        .where('branchId', isEqualTo: schoolId);

    if (whereFilters != null) {
      whereFilters.forEach((key, value) {
        if (value != null) query = query.where(key, isEqualTo: value);
      });
    }
    if (orderByField != null) {
      query = query.orderBy(orderByField, descending: descending);
    }
    if (startAfterDoc != null) {
      query = query.startAfterDocument(startAfterDoc);
    }
    return await query.limit(limit).get();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> streamCollection({
    required String collection,
    required String schoolId,
    Map<String, dynamic>? whereFilters,
  }) {
    Query<Map<String, dynamic>> query = rootCollection(collection)
        .where('branchId', isEqualTo: schoolId);

    if (whereFilters != null) {
      whereFilters.forEach((key, value) {
        if (value != null) query = query.where(key, isEqualTo: value);
      });
    }
    return query.snapshots();
  }
}
