import 'package:flutter/material.dart';

import '../../Config/app_theme.dart';
import '../../Widgets/Auth widgets/login_form_card.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenPadding = constraints.maxWidth < 500 ? 16.0 : 32.0;
            final cardPadding = constraints.maxWidth < 380 ? 22.0 : 38.0;

            return SingleChildScrollView(
              padding: EdgeInsets.all(screenPadding),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - (screenPadding * 2),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Container(
                      padding: EdgeInsets.all(cardPadding),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: AppColors.border),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x120B1F3A),
                            blurRadius: 30,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      child: const LoginFormCard(),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
