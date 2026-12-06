import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/services/auth_service.dart';
import '../../routes/app_routes.dart';

class LoginController extends GetxController {
  LoginController(this._auth);

  final AuthService _auth;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;
  final obscurePassword = true.obs;

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email wajib diisi.';
    if (!GetUtils.isEmail(email)) return 'Format email belum valid.';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password wajib diisi.';
    if (value.length < 6) return 'Password minimal 6 karakter.';
    return null;
  }

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    isLoading.value = true;
    try {
      await _auth.signIn(emailController.text, passwordController.text);
      final arguments = Get.arguments;
      final route = arguments is Map
          ? arguments['returnRoute'] as String?
          : null;
      final routeArguments = arguments is Map
          ? arguments['returnArguments']
          : null;
      Get.offAllNamed(route ?? Routes.home, arguments: routeArguments);
    } on FirebaseAuthException catch (error) {
      Get.snackbar(
        'Login gagal',
        _messageFor(error.code),
        snackPosition: SnackPosition.BOTTOM,
      );
    } on StateError catch (error) {
      Get.snackbar(
        'Firebase belum siap',
        error.message.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  String _messageFor(String code) {
    return switch (code) {
      'invalid-email' => 'Format email belum valid.',
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => 'Email atau password salah.',
      'too-many-requests' => 'Terlalu banyak percobaan. Coba lagi nanti.',
      'network-request-failed' => 'Periksa koneksi internet kamu.',
      _ => 'Login gagal. Periksa email dan password lalu coba lagi.',
    };
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
