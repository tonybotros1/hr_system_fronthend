import 'package:flutter/material.dart';

import '../../Config/app_theme.dart';

class LoginBrandPanel extends StatelessWidget {
  const LoginBrandPanel({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, AppColors.primary, AppColors.accent],
        ),
      ),
      padding: EdgeInsets.all(compact ? 24 : 56),
      child: compact
          ? const _BrandMark(centered: true)
          : const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _BrandMark(),
                Spacer(),
                Text(
                  'Your people.\nOne secure workspace.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    height: 1.25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 18),
                Text(
                  'Company-based HR management with clear permissions, '
                  'controlled access, and a consistent experience on every screen.',
                  style: TextStyle(
                    color: Color(0xffDCEBFF),
                    fontSize: 15,
                    height: 1.7,
                  ),
                ),
              ],
            ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({this.centered = false});

  final bool centered;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: centered
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: Colors.white.withValues(alpha: 0.32)),
          ),
          child: const Icon(Icons.groups_2_outlined, color: Colors.white),
        ),
        const SizedBox(width: 14),
        const Text(
          'HR SYSTEM',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
