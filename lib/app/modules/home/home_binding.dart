import 'package:get/get.dart';

import '../../core/network/dio_client.dart';
import '../../data/remote/game_remote_datasource.dart';
import '../../data/repository/game_repository.dart';
import 'home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DioClient());
    Get.lazyPut(() => GameRemoteDataSource(Get.find<DioClient>()));
    Get.lazyPut(() => GameRepository(Get.find<GameRemoteDataSource>()));
    Get.lazyPut(() => HomeController(Get.find<GameRepository>()));
  }
}
