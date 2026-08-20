import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Controllers/Main screen controllers/main_screen_controller.dart';

class MainScreen extends GetView<MainScreenController> {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = controller.sessionService;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          session.companyName.isEmpty ? 'HR System' : session.companyName,
        ),
        actions: [
          Obx(
            () => IconButton(
              tooltip: 'Logout',
              onPressed: controller.loggingOut.value ? null : controller.logout,
              icon: controller.loggingOut.value
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.logout),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = constraints.maxWidth >= 1024 ? 48.0 : 20.0;
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 32,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  children: [
                    _InfoCard(
                      title: 'Company workspace',
                      value: session.companyName.isEmpty
                          ? session.companyId
                          : session.companyName,
                      icon: Icons.business_outlined,
                    ),
                    _InfoCard(
                      title: 'Signed in as',
                      value: session.userEmail,
                      icon: Icons.person_outline,
                    ),
                    _InfoCard(
                      title: 'Access roles',
                      value: session.roles.isEmpty
                          ? 'No role assigned'
                          : session.roles.join(', '),
                      icon: Icons.admin_panel_settings_outlined,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return SizedBox(
      width: width >= 1024
          ? 330
          : width >= 600
          ? 300
          : width - 40,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Row(
            children: [
              CircleAvatar(child: Icon(icon)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 6),
                    Text(
                      value,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
