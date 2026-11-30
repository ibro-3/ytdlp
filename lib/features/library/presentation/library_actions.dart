import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../../../core/l10n.dart';
import '../../../core/platform.dart';
import '../../download/application/download_controller.dart';
import '../../download/data/download_task.dart';

/// Actions shared by the compact list and the routed detail sheet.
abstract final class LibraryActions {
  static Future<void> handle(
    BuildContext context,
    WidgetRef ref,
    DownloadTask task,
    String action,
  ) async {
    switch (action) {
      case 'open':
        await open(task);
      case 'share':
        await share(task);
      case 'rename':
        await rename(context, ref, task);
      case 'delete':
        await confirmDelete(context, ref, task);
    }
  }

  static Future<void> open(DownloadTask task) async {
    final path = task.filePath;
    if (path == null) return;
    if (AppPlatform.isAndroid) {
      await AppPlatform.openFile(path);
    } else {
      await Process.start(Platform.isWindows ? 'explorer' : 'xdg-open', [
        path,
      ], mode: ProcessStartMode.detached);
    }
  }

  static Future<void> share(DownloadTask task) async {
    final path = task.filePath;
    if (path != null) await AppPlatform.shareFile(path);
  }

  static Future<void> confirmDelete(
    BuildContext context,
    WidgetRef ref,
    DownloadTask task,
  ) async {
    final l10n = l10nOf(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteDownloadTitle),
        content: Text(l10n.deleteDownloadBody(task.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final controller = ref.read(downloadControllerProvider.notifier);
    final index = ref.read(downloadControllerProvider).tasks.indexOf(task);
    await controller.delete(task.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.downloadDeleted),
        action: SnackBarAction(
          label: l10n.undo,
          onPressed: () => controller.restore(task, index),
        ),
      ),
    );
  }

  static Future<void> rename(
    BuildContext context,
    WidgetRef ref,
    DownloadTask task,
  ) async {
    final oldPath = task.filePath;
    if (oldPath == null) return;
    final l10n = l10nOf(context);
    final controller = TextEditingController(text: task.title);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.renameDownload),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(labelText: l10n.name),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final name = controller.text.trim();
    if (name.isEmpty) return;
    final file = File(oldPath);
    final extension = p.extension(file.path);
    final safe = name.replaceAll(RegExp(r'[<>:"/\\|?*]'), '_');
    final newPath = p.join(
      p.dirname(file.path),
      '$safe${extension.isEmpty ? '.mp4' : extension}',
    );
    try {
      if (await file.exists()) await file.rename(newPath);
    } on Object {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.couldNotRename)));
      return;
    }
    await ref
        .read(downloadControllerProvider.notifier)
        .rename(task.id, name, newPath);
  }
}
