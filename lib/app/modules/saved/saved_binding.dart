import 'package:get/get.dart';

import '../../core/services/auth_service.dart';
import '../../data/repository/saved_games_repository.dart';
import 'saved_controller.dart';

class SavedBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SavedGamesRepository());
    Get.lazyPut(
      () => SavedController(
        Get.find<SavedGamesRepository>(),
        Get.find<AuthService>(),
      ),
    );
  }
}
