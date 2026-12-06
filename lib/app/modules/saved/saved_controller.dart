import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../core/services/auth_service.dart';
import '../../data/models/saved_game_model.dart';
import '../../data/repository/saved_games_repository.dart';
import '../../routes/app_routes.dart';

class SavedController extends GetxController {
  SavedController(this._repository, this._auth);

  final SavedGamesRepository _repository;
  final AuthService _auth;

  String get uid => _auth.user.value!.uid;
  String get email => _auth.user.value?.email ?? '';
  Stream<List<SavedGameModel>> get savedGames =>
      _repository.watchSavedGames(uid);

  Future<void> removeGame(String gameId) async {
    try {
      await _repository.removeGame(uid: uid, gameId: gameId);
      Get.snackbar(
        'Dihapus',
        'Game dihapus dari daftar tersimpan.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (error, stackTrace) {
      debugPrint('Removing saved game failed: $error\n$stackTrace');
      Get.snackbar(
        'Gagal menghapus',
        'Periksa koneksi dan aturan akses Firestore.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> logout() async {
    try {
      await _auth.logout();
      Get.offAllNamed(Routes.home);
    } catch (error, stackTrace) {
      debugPrint('Logout failed: $error\n$stackTrace');
      Get.snackbar(
        'Logout gagal',
        'Tidak bisa mengakhiri sesi. Coba lagi.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
