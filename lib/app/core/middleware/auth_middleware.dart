import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../services/auth_service.dart';
import '../../routes/app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    if (Get.find<AuthService>().isLoggedIn) return null;
    return RouteSettings(
      name: Routes.login,
      arguments: {'returnRoute': route ?? Routes.saved},
    );
  }
}
