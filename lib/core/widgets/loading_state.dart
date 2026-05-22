import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';
import 'loading_indicator.dart';

/// Full-screen or inline premium loading state.
class LoadingState extends StatelessWidget {
  final String? message;
  final bool fullScreen;
  final double? size;

  const LoadingState({
    super.key,
    this.message,
    this.fullScreen = false,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    final content = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        LoadingIndicator(size: size ?? 36, color: AppColors.primary),
        if (message != null) ...[
          const SizedBox(height: AppSpacing.lg),
          Text(
            message!,
            style: AppTypography.sectionSubtitle(brightness),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );

    if (fullScreen) {
      return Scaffold(
        backgroundColor: AppColors.adaptiveBackground(brightness),
        body: Center(child: content),
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxxl),
        child: content,
      ),
    );
  }
}
