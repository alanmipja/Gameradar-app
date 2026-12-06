import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {
  AuthService({required this.firebaseReady});

  final bool firebaseReady;
  final Rxn<User> user = Rxn<User>();
  StreamSubscription<User?>? _authSubscription;

  bool get isLoggedIn => user.value != null;

  @override
  void onInit() {
    super.onInit();
    if (firebaseReady && Firebase.apps.isNotEmpty) {
      user.value = FirebaseAuth.instance.currentUser;
      _authSubscription = FirebaseAuth.instance.authStateChanges().listen(
        (value) => user.value = value,
      );
    }
  }

  Future<void> signIn(String email, String password) async {
    _ensureFirebaseReady();
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    user.value = credential.user;
  }

  Future<void> register(String email, String password) async {
    _ensureFirebaseReady();
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: email.trim(),
          password: password,
        );
    user.value = credential.user;
  }

  Future<void> logout() async {
    _ensureFirebaseReady();
    await FirebaseAuth.instance.signOut();
    user.value = null;
  }

  void _ensureFirebaseReady() {
    if (!firebaseReady || Firebase.apps.isEmpty) {
      throw StateError(
        'Firebase belum disiapkan. Ikuti bagian Setup Firebase di README.',
      );
    }
  }

  @override
  void onClose() {
    _authSubscription?.cancel();
    super.onClose();
  }
}
