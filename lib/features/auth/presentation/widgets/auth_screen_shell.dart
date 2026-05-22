import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/lishe_theme_extension.dart';
import '../../../../core/widgets/animated_page_wrapper.dart';

/// Shared auth layout — gradient header, scroll body, optional app bar.
class AuthScreenShell extends StatelessWidget {
  final Widget child;
  final PreferredSizeWidget? appBar;
  final bool showBackButton;
  final VoidCallback? onBack;
  final EdgeInsetsGeometry? padding;
  final Widget? bottomBar;

  const AuthScreenShell({
    super.key,
    required this.child,
    this.appBar,
    this.showBackButton = false,
    this.onBack,
    this.padding,
    this.bottomBar,
  });

  @override
  Widget build(BuildContext context) {
    final ext = context.lisheTheme;
    final topInset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: AppColors.adaptiveBackground(Theme.of(context).brightness),
      appBar: appBar,
      bottomNavigationBar: bottomBar,
      body: AnimatedPageWrapper(
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 260.h,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: ext.heroGradient,
                  ),
                ),
              ),
            ),
            if (showBackButton)
              Positioned(
                top: topInset + AppSpacing.sm,
                left: AppSpacing.sm,
                child: _BackButton(onPressed: onBack),
              ),
            SafeArea(
              child: SingleChildScrollView(
                padding: padding ??
                    EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenHorizontal.w,
                      vertical: AppSpacing.screenVertical.h,
                    ),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const _BackButton({this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface.withValues(alpha: 0.85),
      shape: const CircleBorder(),
      elevation: 0,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed ?? () => Navigator.of(context).maybePop(),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(
            Icons.arrow_back_rounded,
            color: AppColors.adaptiveTextPrimary(Theme.of(context).brightness),
          ),
        ),
      ),
    );
  }
}
