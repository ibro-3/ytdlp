import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n.dart';
import '../../../core/theme/app_tokens.dart';
import '../../download/application/download_controller.dart';
import 'library_actions.dart';
import 'library_screen.dart';

/// Routed detail sheet for `/library/:id`.
///
/// Using a route (instead of a local dialog) makes system Back dismiss it and
/// lets a completed download be linked directly.
class LibraryDetailScreen extends ConsumerWidget {
  const LibraryDetailScreen({super.key, required this.taskId});

  final String taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final task = ref
        .watch(downloadControllerProvider)
        .tasks
        .where((item) => item.id == taskId)
        .firstOrNull;
    if (task == null) {
      return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: Center(child: Text(l10nOf(context).downloadNotFound)),
      );
    }

    final view = LibraryDetailsView(
      task: task,
      onAction: (action) => LibraryActions.handle(context, ref, task, action),
    );
    final wide = MediaQuery.sizeOf(context).width >= AppTokens.wideBreakpoint;
    if (wide) {
      return Align(
        alignment: AlignmentDirectional.centerEnd,
        child: LayoutBuilder(
          builder: (context, constraints) => SizedBox(
            width: AppTokens.sideSheetMaxWidth,
            height: constraints.maxHeight,
            child: Dialog(
              insetPadding: EdgeInsets.zero,
              backgroundColor: Theme.of(context)
                  .colorScheme
                  .surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusDirectional.horizontal(
                  start: Radius.circular(AppTokens.sideSheetRadius),
                ),
              ),
              child: view,
            ),
          ),
        ),
      );
    }
    return Align(
      alignment: Alignment.bottomCenter,
      child: LayoutBuilder(
        builder: (context, constraints) => ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight:
                constraints.maxHeight * AppTokens.pickerSheetMaxHeightFactor,
          ),
          child: Material(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppTokens.bottomSheetRadius),
            ),
            clipBehavior: Clip.antiAlias,
            child: view,
          ),
        ),
      ),
    );
  }
}
