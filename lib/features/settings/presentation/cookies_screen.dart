import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n.dart';
import '../../../shared/confirm.dart';
import '../../../core/theme/app_tokens.dart';
import '../application/settings_controller.dart';
import '../data/app_settings.dart';
import 'options_screen.dart';

/// Import, select and manage Netscape-format cookies files.
class CookiesScreen extends ConsumerWidget {
  const CookiesScreen({super.key});

  Future<void> _import(
    BuildContext context,
    WidgetRef ref, {
    String? initial,
  }) async {
    final l10n = l10nOf(context);
    final nameController = TextEditingController(text: 'cookies');
    final contentController = TextEditingController(text: initial ?? '');
    final imported = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.importCookiesClipboard),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: l10n.cookieName,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentController,
                maxLines: 8,
                decoration: InputDecoration(
                  labelText: l10n.cookiesTextHint,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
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
    if (imported != true || !context.mounted) return;
    final content = contentController.text.trim();
    if (content.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.cookiesEmpty)));
      return;
    }
    final repo = ref.read(cookieRepositoryProvider);
    await repo.save(
      name: nameController.text.trim().isEmpty
          ? 'cookies'
          : nameController.text.trim(),
      content: content,
    );
    final profiles = await ref
        .read(settingsProvider.notifier)
        .reloadCookies(repo);
    if (profiles.isEmpty) return;
    await ref
        .read(settingsProvider.notifier)
        .activateCookie(repo, profiles.last);
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.cookieSaved)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final l10n = l10nOf(context);
    final scheme = Theme.of(context).colorScheme;
    final repo = ref.read(cookieRepositoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.cookiesTitle),
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: l10n.importCookiesClipboard,
            icon: const Icon(Icons.content_paste),
            onPressed: () async {
              final data = await Clipboard.getData(Clipboard.kTextPlain);
              if (!context.mounted) return;
              await _import(context, ref, initial: data?.text);
            },
          ),
          IconButton(
            tooltip: l10n.newCookie,
            icon: const Icon(Icons.add),
            onPressed: () => _import(context, ref),
          ),
        ],
      ),
      body: FutureBuilder<List<CookieProfile>>(
        future: ref.read(settingsProvider.notifier).reloadCookies(repo),
        builder: (context, snapshot) {
          final profiles = snapshot.data ?? settings.cookies;
          if (profiles.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.wideMargin),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.cookie_outlined,
                      size: 48,
                      color: scheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.noCookies,
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.cookiesSubtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppTokens.compactMargin),
            itemCount: profiles.length,
            separatorBuilder: (_, _) => const SizedBox(height: 4),
            itemBuilder: (context, index) {
              final profile = profiles[index];
              final active = settings.network.cookiesPath.endsWith(
                profile.fileName,
              );
              return ListTile(
                leading: Icon(
                  active ? Icons.check_circle : Icons.cookie_outlined,
                  color: active ? scheme.primary : scheme.onSurfaceVariant,
                ),
                title: Text(profile.name),
                subtitle: Text(
                  profile.userAgent.isEmpty
                      ? profile.fileName
                      : profile.userAgent,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () async {
                  await ref
                      .read(settingsProvider.notifier)
                      .activateCookie(repo, profile);
                },
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: l10n.exportCookies,
                      icon: const Icon(Icons.copy_all_outlined),
                      onPressed: () async {
                        final content = await repo.read(profile);
                        if (content != null) {
                          await Clipboard.setData(ClipboardData(text: content));
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.cookieSaved)),
                            );
                          }
                        }
                      },
                    ),
                    IconButton(
                      tooltip: l10n.deleteCookie,
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final confirmed = await showConfirmDialog(
                          context,
                          title: l10n.deleteCookie,
                          message: l10n.confirmDelete,
                          confirmLabel: l10n.delete,
                          cancelLabel: l10n.cancel,
                          destructive: true,
                        );
                        if (!confirmed) return;
                        await repo.delete(profile);
                        await ref
                            .read(settingsProvider.notifier)
                            .deleteCookie(repo, profile);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
