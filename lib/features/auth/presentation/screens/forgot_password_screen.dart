import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../widgets/auth_brand_header.dart';
import '../widgets/auth_form_card.dart';
import '../widgets/auth_form_field.dart';
import '../widgets/auth_screen_shell.dart';
import '../widgets/auth_success_panel.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;
  bool _emailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleResetPassword() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Simulate sending reset email
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isLoading = false;
        _emailSent = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AuthScreenShell(
      showBackButton: true,
      onBack: () => context.go(Routes.login),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _emailSent
            ? _buildSuccessView(key: const ValueKey('success'))
            : _buildFormView(context, l10n, key: const ValueKey('form')),
      ),
    );
  }

  Widget _buildFormView(
    BuildContext context,
    AppLocalizations l10n, {
    required Key key,
  }) {
    return Form(
      key: _formKey,
      child: Column(
        key: key,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: AppSpacing.huge.h),
          const AuthBrandHeader(
            icon: Icons.lock_reset_rounded,
            title: 'Niliposahau Nywila',
            subtitle:
                'Weka barua pepe yako na tutakutumia maelekezo ya kubadilisha nywila.',
          ),
          SizedBox(height: AppSpacing.xxxl.h),
          AuthFormCard(
            children: [
              AuthFormField(
                label: l10n.email,
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                prefixIcon: const Icon(Icons.email_outlined),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'hii sehemu ni lazima';
                  }
                  if (!value.contains('@')) {
                    return 'Tafadhali ingiza anwani ya barua pepe halali';
                  }
                  return null;
                },
              ),
              AppButton(
                text: 'Tuma Kiungo',
                onPressed: _handleResetPassword,
                isLoading: _isLoading,
                icon: Icons.send_rounded,
              ),
              Center(
                child: TextButton(
                  onPressed: () => context.go(Routes.login),
                  child: Text(l10n.login),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessView({required Key key}) {
    return Column(
      key: key,
      children: [
        SizedBox(height: AppSpacing.huge.h),
        AuthSuccessPanel(
          icon: Icons.mark_email_read_rounded,
          title: 'Barua Pepe Imetumwa!',
          message:
              'Tumetuma kiungo cha kubadilisha nywila kwenye barua pepe yako. Tafadhali angalia barua pepe yako na ufuate maelekezo.',
          buttonLabel: 'Rudi Kuingia',
          onButtonPressed: () => context.go(Routes.login),
        ),
      ],
    );
  }
}
