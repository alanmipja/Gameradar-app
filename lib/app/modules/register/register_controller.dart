import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/services/auth_service.dart';
import '../../routes/app_routes.dart';

class RegisterController extends GetxController {
  RegisterController(this._auth);

  final AuthService _auth;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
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

  String? validateConfirmation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Konfirmasi password wajib diisi.';
    }
    if (value != passwordController.text) return 'Password tidak sama.';
    return null;
  }

  Future<void> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    isLoading.value = true;
    try {
      await _auth.register(emailController.text, passwordController.text);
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
        'Pendaftaran gagal',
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
      'email-already-in-use' => 'Email ini sudah terdaftar.',
      'invalid-email' => 'Format email belum valid.',
      'weak-password' => 'Gunakan password yang lebih kuat.',
      'network-request-failed' => 'Periksa koneksi internet kamu.',
      _ => 'Pendaftaran gagal. Coba lagi sebentar.',
    };
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
