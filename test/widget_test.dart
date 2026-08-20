import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hr_system/Controllers/Auth screen controllers/login_screen_controller.dart';
import 'package:hr_system/Screens/Auth Screens/login_screen.dart';
import 'package:hr_system/Services/auth_service.dart';
import 'package:hr_system/Services/session_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('login screen is usable on a mobile width', (tester) async {
    Get.testMode = true;
    Get.put(SessionService());
    Get.put(AuthService());
    Get.put(LoginScreenController());

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      Get.reset();
    });

    await tester.pumpWidget(const GetMaterialApp(home: LoginScreen()));

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
    expect(find.text('Login'), findsOneWidget);
  });
}
