import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/core/services/auth_service.dart';
import 'app/core/theme/app_theme.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var firebaseReady = false;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseReady = Firebase.apps.isNotEmpty;
  } on FirebaseException catch (error) {
    debugPrint('Firebase belum dikonfigurasi: ${error.message}');
  }
  Get.put(AuthService(firebaseReady: firebaseReady), permanent: true);
  runApp(const GameRadarApp());
}

class GameRadarApp extends StatelessWidget {
  const GameRadarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'GameRadar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: Routes.home,
      getPages: AppPages.pages,
    );
  }
}
