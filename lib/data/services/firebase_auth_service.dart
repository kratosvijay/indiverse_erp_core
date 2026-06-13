import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../../domain/models/user.dart';
import '../../domain/models/branch.dart';
import 'firestore_service.dart';

/// Authentication service for Indiverse ERP.
/// Provides session context: organizationId, branchId, institutionType, role.
class FirebaseAuthService extends GetxService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _firestoreService = Get.put(FirestoreService());

  final Rxn<User> firebaseUser = Rxn<User>();
  final Rxn<UserModel> currentUser = Rxn<UserModel>();
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _userSubscription;

  // ── Session getters ─────────────────────────────────────
  bool get isAuthenticated => firebaseUser.value != null;
  UserRole? get userRole => currentUser.value?.role;
  String get organizationId => currentUser.value?.organizationId ?? '';
  String get branchId => currentUser.value?.branchId ?? '';

  /// Legacy alias for backward compatibility
  String? get schoolId => branchId.isEmpty ? null : branchId;

  @override
  void onInit() {
    super.onInit();
    final user = _auth.currentUser;
    firebaseUser.value = user;
    if (user != null) {
      _onAuthStateChanged(user);
    }
    firebaseUser.bindStream(_auth.authStateChanges());
    ever(firebaseUser, _onAuthStateChanged);
  }

  @override
  void onClose() {
    _userSubscription?.cancel();
    super.onClose();
  }

  Future<void> _onAuthStateChanged(User? user) async {
    _userSubscription?.cancel();
    _userSubscription = null;

    if (user == null) {
      currentUser.value = null;
    } else {
      // Real-time listener — detects role changes and termination immediately
      _userSubscription = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .snapshots()
          .listen((snapshot) async {
            if (snapshot.exists && snapshot.data() != null) {
              final userModel = UserModel.fromMap(snapshot.data()!, snapshot.id);
              currentUser.value = userModel;

              if (userModel.isTerminated) {
                Get.snackbar(
                  "Access Revoked",
                  "Your account has been terminated. Logging out...",
                  backgroundColor: Get.theme.colorScheme.error,
                  colorText: Colors.white,
                  duration: const Duration(seconds: 5),
                );
                await signOut();
              }
            } else {
              currentUser.value = null;
            }
          }, onError: (e) {
            Get.log("User profile subscription error: $e");
          });

      await refreshUserProfile(user.uid);
    }
  }

  Future<void> refreshUserProfile(String uid) async {
    try {
      final doc = await _firestoreService.getDocument(
        collection: 'users',
        id: uid,
      );
      if (doc.exists && doc.data() != null) {
        currentUser.value = UserModel.fromMap(doc.data()!, doc.id);
      }
    } catch (e) {
      Get.log("Error loading user profile: $e");
    }
  }

  // ── Sign In ──────────────────────────────────────────────
  Future<UserModel?> signIn(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user != null) {
        await refreshUserProfile(credential.user!.uid);
        return currentUser.value;
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Auth Error", e.message ?? "Authentication failed");
      rethrow;
    }
    return null;
  }

  // ── Sign Up ──────────────────────────────────────────────
  Future<UserModel?> signUp({
    required String email,
    required String password,
    required String name,
    String? organizationId,
    String? branchId,
    String? schoolId, // legacy compatibility
    required UserRole role,
    required String phone,
  }) async {
    final orgId = organizationId ?? schoolId ?? '';
    final brId = branchId ?? schoolId ?? '';
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user != null) {
        final newUser = UserModel(
          id: credential.user!.uid,
          organizationId: orgId,
          branchId: brId,
          email: email,
          name: name,
          role: role,
          phone: phone,
          createdAt: DateTime.now(),
        );
        await _firestoreService.createDocument(
          collection: 'users',
          id: newUser.id,
          data: newUser.toMap(),
        );
        currentUser.value = newUser;
        return newUser;
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Auth Error", e.message ?? "Registration failed");
      rethrow;
    }
    return null;
  }

  // ── Sign Out ─────────────────────────────────────────────
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
