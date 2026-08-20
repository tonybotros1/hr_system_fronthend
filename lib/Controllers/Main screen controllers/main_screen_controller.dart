import 'package:get/get.dart';

import '../../Config/app_routes.dart';
import '../../Services/auth_service.dart';
import '../../Services/session_service.dart';

class MainScreenController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  final SessionService sessionService = Get.find<SessionService>();
  final RxBool loggingOut = false.obs;

  Future<void> logout() async {
    if (loggingOut.isTrue) return;
    loggingOut.value = true;
    final refreshToken = await sessionService.getRefreshToken();
    await _authService.logout(refreshToken);
    await sessionService.clear();
    loggingOut.value = false;
    Get.offAllNamed(AppRoutes.loginScreen);
  }
}
