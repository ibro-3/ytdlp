import 'package:material_ui/material_ui.dart';

import '../core/theme/app_tokens.dart';

/// Shared, accessible empty / error / info state used across screens.
///
/// One of the skill's required component states: a clear title, optional
/// supporting text, at most one primary action and one secondary action. No
/// card wrapping, no color-only meaning; icon is decorative.
///
/// M3 foundations reused from [AppTokens] / [AppType]: emphasized title,
/// `bodyMedium` support, semantic color roles, `titleMedium`/`label` actions.
class StateView extends StatelessWidget {
  const StateView({
    super.key,
    required this.title,
    this.message,
    this.icon,
    this.actionLabel,
    this.onAction,
    this.actionIcon,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.error = false,
    this.maxWidth = 400,
  });

  /// Empty-state convenience: no content yet, optional creation action.
  const StateView.empty({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.inbox_outlined,
    this.actionLabel,
    this.onAction,
    this.actionIcon = Icons.add,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.maxWidth = 400,
  }) : error = false;

  /// Error-state convenience: something failed, optional retry action.
  const StateView.error({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.error_outline,
    this.actionLabel,
    this.onAction,
    this.actionIcon = Icons.refresh,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.maxWidth = 400,
  }) : error = true;

  final String title;
  final String? message;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData? actionIcon;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;
  final bool error;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final accent = error ? scheme.error : scheme.primary;
    final hasAction = actionLabel != null && onAction != null;
    final hasSecondary =
        secondaryActionLabel != null && onSecondaryAction != null;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.wideMargin),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Semantics(
            container: true,
            label: message == null ? title : '$title. $message',
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  ExcludeSemantics(child: Icon(icon, size: 48, color: accent)),
                  const SizedBox(height: 16),
                ],
                ExcludeSemantics(
                  child: Text(
                    title,
                    style: AppType.titleMediumEmphasized.copyWith(
                      color: scheme.onSurface,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                if (message != null) ...[
                  const SizedBox(height: 8),
                  ExcludeSemantics(
                    child: Text(
                      message!,
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
                if (hasAction || hasSecondary) const SizedBox(height: 20),
                if (hasAction)
                  FilledButton.icon(
                    onPressed: onAction,
                    icon: Icon(actionIcon),
                    label: Text(actionLabel!),
                  ),
                if (hasAction && hasSecondary) const SizedBox(height: 8),
                if (hasSecondary)
                  TextButton(
                    onPressed: onSecondaryAction,
                    child: Text(secondaryActionLabel!),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
