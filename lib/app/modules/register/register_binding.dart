import 'package:get/get.dart';

import '../../core/services/auth_service.dart';
import 'register_controller.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RegisterController(Get.find<AuthService>()));
  }
}
