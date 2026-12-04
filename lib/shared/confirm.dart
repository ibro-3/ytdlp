import 'package:material_ui/material_ui.dart';

/// Shows a modal confirmation dialog. Returns true only if the user confirms.
///
/// For destructive actions, [confirmLabel] should name the outcome ("Delete",
/// "Clear") and be rendered with `FilledButton.tonal` semantics in the error
/// role; cancellation returns false. M3 requires clear consequences or
/// recovery for destructive actions.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  String? message,
  required String confirmLabel,
  String? cancelLabel,
  bool destructive = false,
  IconData? icon,
}) async {
  final scheme = Theme.of(context).colorScheme;
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: icon == null ? null : Icon(icon, color: scheme.error),
      title: Text(title),
      content: message == null ? null : Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(cancelLabel ?? 'Cancel'),
        ),
        destructive
            ? FilledButton.tonal(
                style: FilledButton.styleFrom(
                  backgroundColor: scheme.errorContainer,
                  foregroundColor: scheme.onErrorContainer,
                ),
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(confirmLabel),
              )
            : FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(confirmLabel),
              ),
      ],
    ),
  );
  return result ?? false;
}
