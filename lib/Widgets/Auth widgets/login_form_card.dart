import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Controllers/Auth screen controllers/login_screen_controller.dart';
import '../app_primary_button.dart';
import '../app_text_form_field.dart';

class LoginFormCard extends GetView<LoginScreenController> {
  const LoginFormCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AutofillGroup(
      child: Form(
        key: controller.formKeyForLogin,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.groups_2_outlined,
                      color: Colors.white,
                      size: 29,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'HR SYSTEM',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                'Welcome back',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Sign in to your company workspace',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 28),
            AppTextFormField(
              controller: controller.email,
              focusNode: controller.emailFocusNode,
              nextFocusNode: controller.passwordFocusNode,
              labelText: 'Email',
              hintText: 'name@company.com',
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [
                AutofillHints.username,
                AutofillHints.email,
              ],
              prefixIcon: const Icon(Icons.mail_outline),
              validator: controller.validateEmail,
            ),
            const SizedBox(height: 18),
            Obx(
              () => AppTextFormField(
                controller: controller.pass,
                focusNode: controller.passwordFocusNode,
                labelText: 'Password',
                hintText: 'Enter your password',
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                prefixIcon: const Icon(Icons.lock_outline),
                obscureText: controller.obscureText.value,
                validator: controller.validatePassword,
                onFieldSubmitted: (_) => controller.signIn(),
                suffixIcon: IconButton(
                  tooltip: controller.obscureText.value
                      ? 'Show password'
                      : 'Hide password',
                  onPressed: controller.changeObscureTextValue,
                  icon: Icon(
                    controller.obscureText.value
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            Obx(
              () => AppPrimaryButton(
                label: 'Login',
                icon: Icons.login,
                loading: controller.signingInProcess.value,
                onPressed: controller.signIn,
              ),
            ),
            const SizedBox(height: 22),
            Obx(
              () => _BackendStatus(
                connected: controller.backendConnected.value,
                onRetry: controller.checkBackendConnection,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackendStatus extends StatelessWidget {
  const _BackendStatus({required this.connected, required this.onRetry});

  final bool? connected;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (connected == null) {
      return const Center(
        child: Text(
          'Checking server connection…',
          style: TextStyle(fontSize: 11),
        ),
      );
    }

    final isConnected = connected!;
    final color = isConnected ? const Color(0xff16835B) : Colors.red.shade700;
    return Center(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: isConnected ? null : onRetry,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 7),
              Text(
                isConnected
                    ? 'Connected to server'
                    : 'Server unavailable · Tap to retry',
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
