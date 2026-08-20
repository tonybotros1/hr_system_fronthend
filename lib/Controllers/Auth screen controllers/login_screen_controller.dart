import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Config/app_routes.dart';
import '../../Services/auth_service.dart';
import '../../Services/session_service.dart';

class LoginScreenController extends GetxController {
  final TextEditingController email = TextEditingController();
  final TextEditingController pass = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final GlobalKey<FormState> formKeyForLogin = GlobalKey<FormState>();

  final RxBool obscureText = true.obs;
  final RxBool signingInProcess = false.obs;
  final RxnBool backendConnected = RxnBool();

  final AuthService _authService = Get.find<AuthService>();
  final SessionService _sessionService = Get.find<SessionService>();

  @override
  void onReady() {
    super.onReady();
    if (!Get.testMode) checkBackendConnection();
  }

  Future<void> checkBackendConnection() async {
    backendConnected.value = null;
    backendConnected.value = await _authService.checkConnection();
  }

  void changeObscureTextValue() {
    obscureText.toggle();
  }

  String? validateEmail(String? value) {
    final emailValue = value?.trim() ?? '';
    if (emailValue.isEmpty) return 'Please enter your email';
    if (!GetUtils.isEmail(emailValue)) return 'Please enter a valid email';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your password';
    return null;
  }

  Future<void> signIn() async {
    if (signingInProcess.isTrue) return;
    if (!(formKeyForLogin.currentState?.validate() ?? false)) return;

    FocusManager.instance.primaryFocus?.unfocus();
    signingInProcess.value = true;
    try {
      final login = await _authService.login(
        email: email.text,
        password: pass.text,
      );
      backendConnected.value = true;
      await _sessionService.saveLogin(login);
      Get.offAllNamed(AppRoutes.mainScreen);
      Get.snackbar(
        'Login Success',
        login.companyName.isEmpty
            ? 'Welcome'
            : 'Welcome to ${login.companyName}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on AuthException catch (error) {
      backendConnected.value = error.statusCode == null ? false : true;
      Get.snackbar(
        'Alert',
        error.message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade50,
        colorText: Colors.red.shade900,
      );
    } catch (_) {
      Get.snackbar(
        'Unexpected Error',
        'Please try again',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      signingInProcess.value = false;
    }
  }

  // Kept as an alias while moving older screens that call the original name.
  Future<void> singIn() => signIn();

  @override
  void onClose() {
    email.dispose();
    pass.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }
}
