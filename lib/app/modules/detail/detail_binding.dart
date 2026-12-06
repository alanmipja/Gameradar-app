import 'package:get/get.dart';

import '../../core/network/dio_client.dart';
import '../../core/services/auth_service.dart';
import '../../data/remote/game_remote_datasource.dart';
import '../../data/repository/game_repository.dart';
import '../../data/repository/saved_games_repository.dart';
import 'detail_controller.dart';

class DetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DioClient());
    Get.lazyPut(() => GameRemoteDataSource(Get.find<DioClient>()));
    Get.lazyPut(() => GameRepository(Get.find<GameRemoteDataSource>()));
    Get.lazyPut(() => SavedGamesRepository());
    Get.lazyPut(
      () => DetailController(
        Get.find<GameRepository>(),
        Get.find<SavedGamesRepository>(),
        Get.find<AuthService>(),
      ),
    );
  }
}
