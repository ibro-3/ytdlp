import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_tokens.dart';

/// Drag handle for M3 fixed-and-flexible two-pane layouts.
///
/// From M3 (layout.md): the 24dp spacer between panes can hold a handle that
/// resizes the flexible pane, fully collapses/expands the fixed pane, and
/// snaps to the published 360/412dp widths. The preference is persistent.
/// "My design decision (not in M3)": an 8dp keyboard step and a tap-to-toggle
/// gesture, so resizing is reachable without a pointer.
class PaneDragHandle extends StatelessWidget {
  const PaneDragHandle({
    super.key,
    required this.paneWidth,
    required this.minWidth,
    required this.maxWidth,
    required this.label,
    required this.widthLabel,
    required this.onWidthChanged,
    required this.onResizeEnd,
    required this.onToggle,
  });

  final double paneWidth;
  final double minWidth;
  final double maxWidth;
  final String label;
  final String widthLabel;
  final ValueChanged<double> onWidthChanged;
  final VoidCallback onResizeEnd;
  final VoidCallback onToggle;

  static const double _keyboardStep = 8;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final direction = rtl ? -1.0 : 1.0;

    void nudge(double delta) {
      onWidthChanged((paneWidth + delta).clamp(minWidth, maxWidth));
      onResizeEnd();
    }

    return Semantics(
      label: label,
      value: widthLabel,
      button: true,
      child: CallbackShortcuts(
        bindings: {
          SingleActivator(LogicalKeyboardKey.arrowLeft): () =>
              nudge(_keyboardStep * direction),
          SingleActivator(LogicalKeyboardKey.arrowRight): () =>
              nudge(-_keyboardStep * direction),
        },
        child: Focus(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragUpdate: (details) {
              final delta = -details.delta.dx * direction;
              onWidthChanged((paneWidth + delta).clamp(minWidth, maxWidth));
            },
            onHorizontalDragEnd: (_) => onResizeEnd(),
            onTap: onToggle,
            child: MouseRegion(
              cursor: SystemMouseCursors.resizeLeftRight,
              child: SizedBox(
                width: AppTokens.paneSpacer,
                child: Center(
                  child: Container(
                    width: 4,
                    height: 48,
                    decoration: BoxDecoration(
                      color: scheme.outlineVariant,
                      borderRadius: AppTokens.radiusFull,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
