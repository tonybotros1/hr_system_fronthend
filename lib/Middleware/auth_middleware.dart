import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Config/app_routes.dart';
import '../Services/session_service.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final sessionService = Get.find<SessionService>();
    if (!sessionService.isLoggedIn) {
      return const RouteSettings(name: AppRoutes.loginScreen);
    }
    return null;
  }
}
