import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../theme/lishe_theme_extension.dart';

/// Consistent page scaffold with wellness background and safe padding.
class AppScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final bool useGradientHeader;
  final bool extendBodyBehindAppBar;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;

  const AppScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.useGradientHeader = false,
    this.extendBodyBehindAppBar = false,
    this.padding,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final ext = context.lisheTheme;
    final bg = backgroundColor ?? AppColors.adaptiveBackground(brightness);

    Widget content = body;
    if (padding != null) {
      content = Padding(padding: padding!, child: body);
    } else {
      content = Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
        ),
        child: body,
      );
    }

    return Scaffold(
      backgroundColor: bg,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      body: useGradientHeader
          ? Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 220,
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
                SafeArea(child: content),
              ],
            )
          : SafeArea(child: content),
    );
  }
}
