import 'package:get/get.dart';

import '../core/middleware/auth_middleware.dart';
import '../modules/detail/detail_binding.dart';
import '../modules/detail/detail_view.dart';
import '../modules/home/home_binding.dart';
import '../modules/home/home_view.dart';
import '../modules/login/login_binding.dart';
import '../modules/login/login_view.dart';
import '../modules/register/register_binding.dart';
import '../modules/register/register_view.dart';
import '../modules/saved/saved_binding.dart';
import '../modules/saved/saved_view.dart';
import 'app_routes.dart';

abstract final class AppPages {
  static final pages = <GetPage<void>>[
    GetPage<void>(
      name: Routes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage<void>(
      name: Routes.detail,
      page: () => const DetailView(),
      binding: DetailBinding(),
    ),
    GetPage<void>(
      name: Routes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage<void>(
      name: Routes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage<void>(
      name: Routes.saved,
      page: () => const SavedView(),
      binding: SavedBinding(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
