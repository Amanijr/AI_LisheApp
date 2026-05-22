import 'package:flutter/material.dart';
import '../constants/app_animations.dart';
import '../theme/component_styles.dart';
import '../theme/lishe_theme_extension.dart';

/// Premium wellness card — soft elevation, rounded corners, optional tap.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final Gradient? gradient;
  final VoidCallback? onTap;
  final double elevation;
  final BorderRadius? borderRadius;
  final bool animateOnMount;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.color,
    this.gradient,
    this.onTap,
    this.elevation = 1,
    this.borderRadius,
    this.animateOnMount = false,
  });

  @override
  Widget build(BuildContext context) {
    final ext = context.lisheTheme;
    final radius = borderRadius ?? ext.cardRadius;

    Widget content = AnimatedContainer(
      duration: AppAnimations.normal,
      curve: AppAnimations.standard,
      margin: margin,
      decoration: ComponentStyles.cardDecoration(
        context: context,
        color: color,
        elevation: elevation,
        borderRadius: radius,
        gradient: gradient,
      ),
      child: Material(
        color: Colors.transparent,
        child: onTap != null
            ? InkWell(
                onTap: onTap,
                borderRadius: radius,
                splashColor: Theme.of(context).splashColor,
                child: Padding(
                  padding: padding ?? const EdgeInsets.all(16),
                  child: child,
                ),
              )
            : Padding(
                padding: padding ?? const EdgeInsets.all(16),
                child: child,
              ),
      ),
    );

    if (animateOnMount) {
      content = _FadeInOnMount(child: content);
    }

    return content;
  }
}

class _FadeInOnMount extends StatefulWidget {
  final Widget child;
  const _FadeInOnMount({required this.child});

  @override
  State<_FadeInOnMount> createState() => _FadeInOnMountState();
}

class _FadeInOnMountState extends State<_FadeInOnMount>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppAnimations.normal,
    );
    _opacity = CurvedAnimation(parent: _controller, curve: AppAnimations.enter);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _opacity, child: widget.child);
  }
}
