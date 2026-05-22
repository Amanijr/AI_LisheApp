import 'package:flutter/material.dart';
import 'onboarding_footer.dart';
import 'onboarding_screen_shell.dart';
import 'onboarding_step_header.dart';

/// Standard step layout: gradient shell, progress header, scroll body, sticky footer.
class OnboardingStepPage extends StatelessWidget {
  final int step;
  final String title;
  final String subtitle;
  final Widget body;
  final OnboardingFooter footer;
  final VoidCallback? onBack;

  const OnboardingStepPage({
    super.key,
    required this.step,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.footer,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return OnboardingScreenShell(
      header: OnboardingStepHeader(
        step: step,
        title: title,
        subtitle: subtitle,
        onBack: onBack ?? () => Navigator.of(context).maybePop(),
      ),
      body: body,
      footer: footer,
    );
  }
}
