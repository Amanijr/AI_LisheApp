import 'package:flutter/material.dart';
import '../constants/app_animations.dart';

/// Wraps screen content with a subtle fade + slide entrance animation.
class AnimatedPageWrapper extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Offset slideBegin;

  const AnimatedPageWrapper({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.slideBegin = const Offset(0, 0.03),
  });

  @override
  State<AnimatedPageWrapper> createState() => _AnimatedPageWrapperState();
}

class _AnimatedPageWrapperState extends State<AnimatedPageWrapper>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppAnimations.page,
    );
    final curved = CurvedAnimation(
      parent: _controller,
      curve: AppAnimations.enter,
    );
    _opacity = curved;
    _offset = Tween<Offset>(
      begin: widget.slideBegin,
      end: Offset.zero,
    ).animate(curved);

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _offset,
        child: widget.child,
      ),
    );
  }
}
