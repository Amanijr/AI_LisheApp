import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';
import '../theme/component_styles.dart';
import 'loading_indicator.dart';

enum AppButtonVariant { primary, secondary, tonal, text }

/// Premium wellness button — preserves existing API, adds variants.
class AppButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final bool isTextButton;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final AppButtonVariant variant;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.isTextButton = false,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.variant = AppButtonVariant.primary,
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  AppButtonVariant get _resolvedVariant {
    if (widget.isTextButton) return AppButtonVariant.text;
    if (widget.isOutlined) return AppButtonVariant.secondary;
    return widget.variant;
  }

  @override
  Widget build(BuildContext context) {
    final height = widget.height ?? 52.0;
    final child = _buildChild();

    return _buildButton(context, height, child);
  }

  Widget _buildButton(BuildContext context, double height, Widget child) {
    final onPressed = widget.isLoading ? null : widget.onPressed;
    final width = widget.width;

    switch (_resolvedVariant) {
      case AppButtonVariant.text:
        return TextButton(
          onPressed: onPressed,
          style: ComponentStyles.textButton(context: context),
          onLongPress: null,
          child: child,
        );
      case AppButtonVariant.secondary:
        return OutlinedButton(
          onPressed: onPressed,
          style: ComponentStyles.secondaryButton(
            context: context,
            width: width,
            height: height,
          ),
          child: child,
        );
      case AppButtonVariant.tonal:
        return FilledButton(
          onPressed: onPressed,
          style: ComponentStyles.tonalButton(
            context: context,
            width: width,
            height: height,
          ),
          child: child,
        );
      case AppButtonVariant.primary:
        return ElevatedButton(
          onPressed: onPressed,
          style: ComponentStyles.primaryButton(
            context: context,
            width: width,
            height: height,
          ).copyWith(
            backgroundColor: widget.backgroundColor != null
                ? WidgetStateProperty.all(widget.backgroundColor)
                : null,
            foregroundColor: widget.textColor != null
                ? WidgetStateProperty.all(widget.textColor)
                : null,
          ),
          child: child,
        );
    }
  }

  Widget _buildChild() {
    if (widget.isLoading) {
      return LoadingIndicator(
        size: 22,
        color: _resolvedVariant == AppButtonVariant.secondary ||
                _resolvedVariant == AppButtonVariant.text
            ? AppColors.primary
            : AppColors.textOnPrimary,
      );
    }

    final label = Text(
      widget.text,
      style: AppTypography.buttonLabel.copyWith(
        fontSize: 16.sp,
        color: widget.textColor,
      ),
    );

    if (widget.icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(widget.icon, size: 20.sp),
          SizedBox(width: AppSpacing.sm.w),
          label,
        ],
      );
    }

    return label;
  }
}
