import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/component_styles.dart';
import '../../../../core/theme/lishe_theme_extension.dart';
import '../../../../core/widgets/app_text_field.dart';

/// Auth-styled text field for use inside [AuthFormCard].
class AuthFormField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final void Function(String)? onChanged;
  final bool enabled;
  final int? maxLines;
  final TextInputAction? textInputAction;

  const AuthFormField({
    super.key,
    required this.label,
    this.hint,
    this.controller,
    this.keyboardType,
    this.obscureText = false,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.enabled = true,
    this.maxLines = 1,
    this.textInputAction,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: label,
      hint: hint,
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      onChanged: onChanged,
      enabled: enabled,
      maxLines: maxLines,
      textInputAction: textInputAction,
      compact: true,
    );
  }
}

/// Tappable picker row matching auth input styling.
class AuthPickerField extends StatelessWidget {
  final String label;
  final String value;
  final String placeholder;
  final IconData icon;
  final VoidCallback onTap;

  const AuthPickerField({
    super.key,
    required this.label,
    required this.value,
    required this.placeholder,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasValue = value.isNotEmpty;
    final radius = context.lisheTheme.inputRadius;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: InputDecorator(
          decoration: ComponentStyles.inputDecoration(
            context: context,
            label: label,
            hint: placeholder,
            prefixIcon: Icon(icon, color: AppColors.primary, size: 22),
          ),
          child: Text(
            hasValue ? value : placeholder,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: hasValue
                      ? Theme.of(context).colorScheme.onSurface
                      : AppColors.textTertiary,
                ),
          ),
        ),
      ),
    );
  }
}

/// Dropdown styled like other auth fields.
class AuthDropdownField<T> extends StatelessWidget {
  final String label;
  final IconData icon;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;

  const AuthDropdownField({
    super.key,
    required this.label,
    required this.icon,
    required this.value,
    required this.items,
    required this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items,
      onChanged: onChanged,
      validator: validator,
      decoration: ComponentStyles.inputDecoration(
        context: context,
        label: label,
        prefixIcon: Icon(icon, color: AppColors.primary, size: 22),
      ),
      borderRadius: context.lisheTheme.inputRadius,
      icon: Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.primary),
      style: Theme.of(context).textTheme.bodyLarge,
      dropdownColor: Theme.of(context).colorScheme.surface,
    );
  }
}

/// Password visibility toggle for auth forms.
class AuthPasswordToggle extends StatelessWidget {
  final bool obscure;
  final VoidCallback onToggle;

  const AuthPasswordToggle({
    super.key,
    required this.obscure,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: AppColors.textSecondary,
        size: 22,
      ),
      onPressed: onToggle,
    );
  }
}
