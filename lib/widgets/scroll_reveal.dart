import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Wraps [child] and animates it in (fade + slide) the first time it
/// becomes visible on screen. Use a unique [id] per instance.
class ScrollReveal extends StatefulWidget {
  final Widget child;
  final String id;
  final Duration delay;
  final Duration duration;
  final Offset beginOffset;

  const ScrollReveal({
    super.key,
    required this.child,
    required this.id,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 700),
    this.beginOffset = const Offset(0, 0.15),
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: widget.duration);
  late final Animation<double> _fade =
      CurvedAnimation(parent: _controller, curve: Curves.easeOut);
  late final Animation<Offset> _slide = Tween<Offset>(
    begin: widget.beginOffset,
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

  bool _played = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onVisibility(VisibilityInfo info) {
    if (_played) return;
    if (info.visibleFraction > 0.15) {
      _played = true;
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('reveal-${widget.id}'),
      onVisibilityChanged: _onVisibility,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Opacity(
            opacity: _fade.value,
            child: Transform.translate(
              offset: Offset(
                _slide.value.dx * 100,
                _slide.value.dy * 100,
              ),
              child: child,
            ),
          );
        },
        child: widget.child,
      ),
    );
  }
}
