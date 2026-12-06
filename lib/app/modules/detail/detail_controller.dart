import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../core/services/auth_service.dart';
import '../../data/models/game_model.dart';
import '../../data/repository/game_repository.dart';
import '../../data/repository/saved_games_repository.dart';
import '../../routes/app_routes.dart';

class DetailController extends GetxController {
  DetailController(this._gameRepository, this._savedRepository, this._auth);

  final GameRepository _gameRepository;
  final SavedGamesRepository _savedRepository;
  final AuthService _auth;
  final game = Rxn<GameModel>();
  final detailError = RxnString();
  final isSaving = false.obs;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments is GameModel) {
      game.value = arguments;
      loadDetails(arguments.id);
    }
  }

  Future<void> loadDetails(int id) async {
    detailError.value = null;
    try {
      game.value = await _gameRepository.getGame(id);
    } catch (error, stackTrace) {
      debugPrint('Game detail load failed: $error\n$stackTrace');
      detailError.value = error.toString();
    }
  }

  bool requireLogin() {
    if (_auth.isLoggedIn) return true;
    Get.toNamed(
      Routes.login,
      arguments: {'returnRoute': Routes.detail, 'returnArguments': game.value},
    );
    return false;
  }

  Future<void> saveGame(String note) async {
    final selectedGame = game.value;
    final uid = _auth.user.value?.uid;
    if (selectedGame == null || uid == null || !_auth.isLoggedIn) {
      requireLogin();
      return;
    }
    isSaving.value = true;
    try {
      await _savedRepository.saveGame(uid: uid, game: selectedGame, note: note);
      Get.back();
      Get.snackbar(
        'Tersimpan',
        'Game berhasil ditambahkan ke daftar kamu.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (error, stackTrace) {
      debugPrint('Saving game failed: $error\n$stackTrace');
      Get.snackbar(
        'Gagal menyimpan',
        'Tidak bisa menyimpan game. Periksa konfigurasi dan koneksi Firebase.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSaving.value = false;
    }
  }
}
