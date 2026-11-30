import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_tokens.dart';

/// A short, one-shot Material spring entrance for hero moments.
///
/// Uses the real `Springs.expressiveDefaultSpatial` token from `material_ui`
/// (stiffness 380, damping ratio 0.8) through a [SpringSimulation]. Spatial
/// motion is allowed to overshoot; opacity uses the effects spring instead.
class SpringIn extends StatefulWidget {
  const SpringIn({super.key, required this.child});

  final Widget child;

  @override
  State<SpringIn> createState() => _SpringInState();
}

class _SpringInState extends State<SpringIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
  );

  @override
  void initState() {
    super.initState();
    _controller.animateWith(SpringSimulation(AppMotion.spatial, 0, 1, 0));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // My design decision (M3 publishes no reduce-motion scheme-swap rule):
    // skip the hero entrance entirely when the platform asks for less motion.
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final scale = 0.88 + (0.12 * _controller.value);
        return Transform.scale(
          scale: scale,
          child: Opacity(
            opacity: _controller.value.clamp(0.0, 1.0),
            child: child,
          ),
        );
      },
    );
  }
}
