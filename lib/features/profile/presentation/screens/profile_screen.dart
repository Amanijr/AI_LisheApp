import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/router/routes.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/user_profile.dart';
import '../provider/profile_provider.dart';
import '../widgets/profile_form_section.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_legal_panel.dart';
import '../widgets/profile_settings_panel.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen>
    with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _heightController = TextEditingController();
  final _targetWeightController = TextEditingController();

  bool _isEditing = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _heightController.dispose();
    _targetWeightController.dispose();
    super.dispose();
  }

  void _initializeControllers(UserProfile profile) {
    _fullNameController.text = profile.fullName;
    _emailController.text = profile.email;
    _phoneController.text = profile.phoneNumber ?? '';
    _heightController.text = profile.height?.toString() ?? '';
    _targetWeightController.text = profile.targetWeight?.toString() ?? '';
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context);
    final profileAsync = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor:
          AppColors.adaptiveBackground(Theme.of(context).brightness),
      appBar: AppBar(
        title: Text(l10n.profile),
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: l10n.edit,
              onPressed: () => setState(() => _isEditing = true),
            ),
          if (_isEditing)
            IconButton(
              icon: const Icon(Icons.close_rounded),
              onPressed: () {
                setState(() => _isEditing = false);
                profileAsync.whenData((profile) {
                  if (profile != null) _initializeControllers(profile);
                });
              },
            ),
        ],
      ),
      body: profileAsync.when(
        loading: () => const Center(child: LoadingIndicator()),
        error: (err, _) => EmptyState(
          icon: Icons.person_off_outlined,
          title: 'Imeshindwa kupakia wasifu',
          message: '$err',
          actionLabel: 'Jaribu tena',
          onAction: () => ref.invalidate(profileProvider),
        ),
        data: (profile) {
          if (profile == null) {
            return const EmptyState(
              icon: Icons.person_outline_rounded,
              title: 'Wasifu haupatikani',
              message: 'Tafadhali ingia tena au wasiliana na msaada.',
            );
          }

          if (_fullNameController.text.isEmpty) {
            _initializeControllers(profile);
          }

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontal.w,
              AppSpacing.lg.h,
              AppSpacing.screenHorizontal.w,
              AppSpacing.huge.h,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileHeader(
                    name: profile.fullName,
                    email: profile.email,
                    cohort: profile.cohort,
                    imageUrl: profile.profileImage,
                    onImageTap: () {
                      // TODO: Implement image picker
                    },
                  ),
                  SizedBox(height: AppSpacing.xxl.h),
                  ProfileFormSection(
                    title: 'Taarifa Binafsi',
                    children: [
                      AppTextField(
                        label: l10n.fullName,
                        controller: _fullNameController,
                        enabled: _isEditing,
                        prefixIcon: const Icon(Icons.person_outline_rounded),
                        validator: (value) {
                          if (_isEditing &&
                              (value == null || value.isEmpty)) {
                            return 'Sehemu hii inahitajika';
                          }
                          return null;
                        },
                      ),
                      AppTextField(
                        label: l10n.email,
                        controller: _emailController,
                        enabled: _isEditing,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: const Icon(Icons.email_outlined),
                        validator: (value) {
                          if (_isEditing &&
                              (value == null || value.isEmpty)) {
                            return 'Sehemu hii inahitajika';
                          }
                          return null;
                        },
                      ),
                      AppTextField(
                        label: l10n.phoneNumber,
                        controller: _phoneController,
                        enabled: _isEditing,
                        keyboardType: TextInputType.phone,
                        prefixIcon: const Icon(Icons.phone_outlined),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.xxl.h),
                  ProfileFormSection(
                    title: 'Vipimo vya Mwili',
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: AppTextField(
                              label: '${l10n.height} (cm)',
                              controller: _heightController,
                              enabled: _isEditing,
                              keyboardType: TextInputType.number,
                              prefixIcon: const Icon(Icons.height_rounded),
                            ),
                          ),
                          SizedBox(width: AppSpacing.md.w),
                          Expanded(
                            child: AppTextField(
                              label: '${l10n.targetWeight} (kg)',
                              controller: _targetWeightController,
                              enabled: _isEditing,
                              keyboardType: TextInputType.number,
                              prefixIcon: const Icon(
                                Icons.monitor_weight_outlined,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (_isEditing) ...[
                    SizedBox(height: AppSpacing.xxl.h),
                    _buildEditActions(context, l10n, profile),
                  ],
                  SizedBox(height: AppSpacing.xxxl.h),
                  SectionHeader(
                    title: l10n.settings,
                    padding: EdgeInsets.zero,
                  ),
                  const ProfileSettingsPanel(),
                  SizedBox(height: AppSpacing.xxl.h),
                  SectionHeader(
                    title: 'Akaunti',
                    padding: EdgeInsets.zero,
                  ),
                  const ProfileLegalPanel(),
                  SizedBox(height: AppSpacing.xxl.h),
                  AppButton(
                    text: l10n.logout,
                    onPressed: () => _confirmLogout(context, l10n),
                    backgroundColor: AppColors.error,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEditActions(
    BuildContext context,
    AppLocalizations l10n,
    UserProfile profile,
  ) {
    final formState = ref.watch(profileFormNotifierProvider);
    final formNotifier = ref.read(profileFormNotifierProvider.notifier);

    return Column(
      children: [
        AppButton(
          text: l10n.save,
          onPressed: () async {
            if (!_formKey.currentState!.validate()) return;

            formNotifier.updateFullName(_fullNameController.text);
            formNotifier.updateEmail(_emailController.text);
            formNotifier.updatePhoneNumber(_phoneController.text);
            formNotifier.updateHeight(_heightController.text);
            formNotifier.updateTargetWeight(_targetWeightController.text);

            final success = await formNotifier.submit();
            if (!mounted) return;

            if (success) {
              setState(() => _isEditing = false);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.success),
                  backgroundColor: AppColors.success,
                ),
              );
            } else if (formState.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(formState.errorMessage!),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          isLoading: formState.isLoading,
        ),
        SizedBox(height: AppSpacing.md.h),
        AppButton(
          text: l10n.cancel,
          onPressed: () {
            setState(() => _isEditing = false);
            _initializeControllers(profile);
          },
          isOutlined: true,
        ),
      ],
    );
  }

  Future<void> _confirmLogout(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.logout),
        content: const Text('Una uhakika unataka kutoka?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              l10n.logout,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await ref.read(authNotifierProvider.notifier).logout();
      if (mounted) {
        context.go(Routes.login);
      }
    }
  }
}
