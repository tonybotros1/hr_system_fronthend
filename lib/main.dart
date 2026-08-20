import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'Config/app_routes.dart';
import 'Config/app_theme.dart';
import 'Controllers/Auth screen controllers/login_screen_controller.dart';
import 'Controllers/Main screen controllers/main_screen_controller.dart';
import 'Middleware/auth_middleware.dart';
import 'Screens/Auth Screens/login_screen.dart';
import 'Screens/Main screens/main_screen.dart';
import 'Services/auth_service.dart';
import 'Services/session_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sessionService = Get.put(SessionService(), permanent: true);
  await sessionService.initialize();
  Get.put(AuthService(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final sessionService = Get.find<SessionService>();

    return GetMaterialApp(
      title: 'HR System',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: sessionService.isLoggedIn
          ? AppRoutes.mainScreen
          : AppRoutes.loginScreen,
      getPages: [
        GetPage(
          name: AppRoutes.loginScreen,
          page: () => const LoginScreen(),
          binding: BindingsBuilder(() {
            Get.lazyPut(LoginScreenController.new);
          }),
        ),
        GetPage(
          name: AppRoutes.mainScreen,
          page: () => const MainScreen(),
          binding: BindingsBuilder(() {
            Get.lazyPut(MainScreenController.new);
          }),
          middlewares: [AuthMiddleware()],
        ),
      ],
    );
  }
}
