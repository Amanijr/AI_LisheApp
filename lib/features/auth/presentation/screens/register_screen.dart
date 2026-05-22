import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_brand_header.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_form_card.dart';
import '../widgets/auth_form_field.dart';
import '../widgets/auth_screen_shell.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  DateTime? _selectedDate;
  String? _selectedGender;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 20)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      helpText: 'Chagua tarehe ya kuzaliwa',
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  String get _dateLabel {
    if (_selectedDate == null) return '';
    final d = _selectedDate!;
    return '${d.day}/${d.month}/${d.year}';
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tafadhali chagua tarehe ya kuzaliwa'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (_selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tafadhali chagua jinsia'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final authNotifier = ref.read(authNotifierProvider.notifier);
    final success = await authNotifier.register(
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      dateOfBirth: _selectedDate!,
      gender: _selectedGender!,
      password: _passwordController.text,
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Usajili umefanikiwa!'),
          backgroundColor: AppColors.success,
        ),
      );
      context.go(Routes.cohortSelection);
    } else if (mounted) {
      final error = ref.read(authNotifierProvider).errorMessage;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error ?? 'Imeshindwa kujisajili'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final authState = ref.watch(authNotifierProvider);

    return AuthScreenShell(
      showBackButton: true,
      onBack: () => context.go(Routes.login),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: AppSpacing.section.h),
            AuthBrandHeader(
              icon: Icons.person_add_alt_1_rounded,
              title: 'Karibu',
              subtitle: 'Tengeneza akaunti yako ili kuanza safari ya lishe.',
              iconSize: 36,
              ringSize: 76,
            ),
            SizedBox(height: AppSpacing.xxl.h),
            AuthFormCard(
              children: [
                AuthFormField(
                  label: 'Jina kamili',
                  controller: _fullNameController,
                  textInputAction: TextInputAction.next,
                  prefixIcon: const Icon(Icons.person_outline),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Sehemu hii ni lazima';
                    }
                    return null;
                  },
                ),
                AuthFormField(
                  label: 'Barua pepe',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  prefixIcon: const Icon(Icons.email_outlined),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Sehemu hii ni lazima';
                    }
                    if (!value.contains('@')) {
                      return 'Tafadhali ingiza barua pepe sahihi';
                    }
                    return null;
                  },
                ),
                AuthFormField(
                  label: 'Nambari ya simu',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  prefixIcon: const Icon(Icons.phone_outlined),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Sehemu hii ni lazima';
                    }
                    return null;
                  },
                ),
                AuthPickerField(
                  label: 'Tarehe ya kuzaliwa',
                  value: _dateLabel,
                  placeholder: 'Chagua tarehe',
                  icon: Icons.calendar_today_outlined,
                  onTap: () => _selectDate(context),
                ),
                AuthDropdownField<String>(
                  label: 'Jinsia',
                  icon: Icons.wc_outlined,
                  value: _selectedGender,
                  items: const [
                    DropdownMenuItem(value: 'male', child: Text('Mwanaume')),
                    DropdownMenuItem(value: 'female', child: Text('Mwanamke')),
                  ],
                  onChanged: (value) => setState(() => _selectedGender = value),
                  validator: (value) {
                    if (value == null) return 'Sehemu hii ni lazima';
                    return null;
                  },
                ),
                AuthFormField(
                  label: 'Nywila',
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.next,
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: AuthPasswordToggle(
                    obscure: _obscurePassword,
                    onToggle: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Sehemu hii ni lazima';
                    }
                    if (value.length < 6) {
                      return 'Nywila lazima iwe angalau herufi 6';
                    }
                    return null;
                  },
                ),
                AuthFormField(
                  label: 'Thibitisha nywila',
                  controller: _confirmPasswordController,
                  obscureText: _obscureConfirmPassword,
                  textInputAction: TextInputAction.done,
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: AuthPasswordToggle(
                    obscure: _obscureConfirmPassword,
                    onToggle: () => setState(
                      () => _obscureConfirmPassword = !_obscureConfirmPassword,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Sehemu hii ni lazima';
                    }
                    if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                AppButton(
                  text: l10n.register,
                  onPressed: _handleRegister,
                  isLoading: authState.isLoading,
                ),
              ],
            ),
            AuthFooterLink(
              prompt: 'Tayari una akaunti?',
              actionLabel: l10n.login,
              onAction: () => context.go(Routes.login),
            ),
            SizedBox(height: AppSpacing.xxl.h),
          ],
        ),
      ),
    );
  }
}
