import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_tokens.dart';

/// A small single-select group.
///
/// From M3 (components/buttons.md): connected groups use **2dp** padding and
/// use shape (round → square) plus color to show selection. Flutter's
/// `material_ui` does not ship the new button-group widget yet, so this is a
/// local implementation of the published geometry.
/// Design decision: 48dp height and 16dp horizontal padding, for accessible
/// targets.
class ConnectedButtonGroup<T> extends StatelessWidget {
  const ConnectedButtonGroup({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.icons,
    this.showTooltips = false,
  });

  final List<(T value, String label)> options;
  final T selected;
  final ValueChanged<T> onChanged;

  /// Optional leading icons; the label can be empty for icon-only groups.
  final List<IconData>? icons;

  /// Expose the label as a tooltip when it is not painted (icon-only groups).
  final bool showTooltips;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        return Wrap(
          spacing: AppTokens.connectedGroupGap,
          runSpacing: AppTokens.connectedGroupGap,
          children: [
            for (var i = 0; i < options.length; i++)
              SizedBox(
                width: constraints.maxWidth < AppTokens.connectedGroupBreakpoint
                    ? (constraints.maxWidth -
                              AppTokens.connectedGroupGap *
                                  (options.length - 1)) /
                          options.length
                    : null,
                child: _Segment(
                  label: options[i].$2,
                  icon: icons != null && i < icons!.length ? icons![i] : null,
                  tooltip: showTooltips ? options[i].$2 : null,
                  selected: options[i].$1 == selected,
                  selectedColor: scheme.secondaryContainer,
                  selectedTextColor: scheme.onSecondaryContainer,
                  unselectedColor: scheme.surfaceContainerHigh,
                  unselectedTextColor: scheme.onSurfaceVariant,
                  onTap: () => onChanged(options[i].$1),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Segment extends StatefulWidget {
  const _Segment({
    required this.label,
    this.icon,
    this.tooltip,
    required this.selected,
    required this.selectedColor,
    required this.selectedTextColor,
    required this.unselectedColor,
    required this.unselectedTextColor,
    required this.onTap,
  });

  final String label;
  final IconData? icon;
  final String? tooltip;
  final bool selected;
  final Color selectedColor;
  final Color selectedTextColor;
  final Color unselectedColor;
  final Color unselectedTextColor;
  final VoidCallback onTap;

  @override
  State<_Segment> createState() => _SegmentState();
}

class _SegmentState extends State<_Segment> with TickerProviderStateMixin {
  late final AnimationController _shape = AnimationController.unbounded(
    vsync: this,
  );
  late final AnimationController _effect = AnimationController.unbounded(
    vsync: this,
  );

  @override
  void initState() {
    super.initState();
    final initial = widget.selected ? 1.0 : 0.0;
    _shape.value = initial;
    _effect.value = initial;
  }

  @override
  void didUpdateWidget(_Segment oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      final target = widget.selected ? 1.0 : 0.0;
      // My design decision (M3 publishes no reduce-motion rule): jump straight
      // to the target when the platform asks for less motion.
      if (MediaQuery.disableAnimationsOf(context)) {
        _shape.value = target;
        _effect.value = target;
        return;
      }
      // Shape is spatial (may bounce); color is effects (never overshoots).
      _shape.animateWith(
        SpringSimulation(AppMotion.spatial, _shape.value, target, 0),
      );
      _effect.animateWith(
        SpringSimulation(AppMotion.effects, _effect.value, target, 0),
      );
    }
  }

  @override
  void dispose() {
    _shape.dispose();
    _effect.dispose();
    super.dispose();
  }

  Widget _segmentContent(BuildContext context) {
    final labelStyle = widget.selected
        ? AppType.labelLargeEmphasized.copyWith(color: widget.selectedTextColor)
        : Theme.of(context).textTheme.labelLarge
              ?.copyWith(color: widget.unselectedTextColor);
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.icon != null)
          Padding(
            padding: EdgeInsets.only(right: widget.label.isEmpty ? 0 : 8),
            child: Icon(
              widget.icon,
              size: 20,
              color: widget.selected
                  ? widget.selectedTextColor
                  : widget.unselectedTextColor,
            ),
          ),
        if (widget.label.isNotEmpty) Text(widget.label, style: labelStyle),
      ],
    );
    return widget.tooltip == null
        ? content
        : Tooltip(message: widget.tooltip!, child: content);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_shape, _effect]),
      child: _segmentContent(context),
      builder: (context, child) {
        final shape = _shape.value.clamp(0.0, 1.0);
        // Interpolate between the two M3 shape tokens (fully round → 12dp)
        // instead of hand-authoring the 720 → 12 range here.
        final borderRadius = BorderRadius.lerp(
          AppTokens.radiusFull,
          const BorderRadius.all(Radius.circular(AppTokens.radiusMd)),
          shape,
        )!;
        final color = Color.lerp(
          widget.unselectedColor,
          widget.selectedColor,
          _effect.value.clamp(0.0, 1.0),
        );
        return Container(
          decoration: BoxDecoration(color: color, borderRadius: borderRadius),
          child: Material(
            color: Colors.transparent,
            borderRadius: borderRadius,
            child: InkWell(
              borderRadius: borderRadius,
              onTap: widget.onTap,
              child: SizedBox(
                height: 48, // accessible target (M3)
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(child: child),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
