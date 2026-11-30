import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/url_validation.dart';
import '../application/settings_controller.dart';

/// Raw yt-dlp command runner with saved-template shortcuts. The URL, when
/// supplied, is always appended after `--` so it cannot become an option.
class TerminalScreen extends ConsumerStatefulWidget {
  const TerminalScreen({super.key});

  @override
  ConsumerState<TerminalScreen> createState() => _TerminalScreenState();
}

class _TerminalScreenState extends ConsumerState<TerminalScreen> {
  final _args = TextEditingController();
  final _url = TextEditingController();
  var _output = '';
  var _busy = false;
  var _error = '';

  @override
  void dispose() {
    _args.dispose();
    _url.dispose();
    super.dispose();
  }

  Future<void> _run() async {
    final l10n = l10nOf(context);
    final url = _url.text.trim();
    if (url.isNotEmpty) {
      final invalid = UrlValidation.validate(url, l10n: l10n);
      if (invalid != null) {
        setState(() => _error = invalid);
        return;
      }
    }
    setState(() {
      _busy = true;
      _error = '';
      _output = '';
    });
    try {
      final settings = ref.read(settingsProvider);
      final output = await ref
          .read(snarfServiceProvider)
          .runCommand(
            _args.text,
            url: url.isEmpty ? null : url,
            binaryPath: await ref
                .read(snarfServiceProvider)
                .resolveBinary(settings.ytDlpPath),
          );
      if (!mounted) return;
      setState(() => _output = output);
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _error = '$error');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = l10nOf(context);
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;
    final templates = ref.watch(settingsProvider).commandTemplates;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.terminalTitle),
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppTokens.compactMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _url,
              decoration: InputDecoration(
                labelText: l10n.terminalUrl,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _args,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: l10n.terminalArgsHint,
                hintText: '--write-subs --sub-langs en',
                border: const OutlineInputBorder(),
              ),
              style: const TextStyle(fontFamily: 'monospace'),
            ),
            const SizedBox(height: 12),
            if (templates.isNotEmpty) ...[
              Text(l10n.terminalInsertTemplate, style: theme.titleSmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (final template in templates)
                    ActionChip(
                      label: Text(template.label),
                      onPressed: () {
                        final existing = _args.text.trim();
                        _args.text = existing.isEmpty
                            ? template.args
                            : '$existing ${template.args}';
                      },
                    ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            FilledButton.icon(
              onPressed: _busy ? null : _run,
              icon: _busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.play_arrow),
              label: Text(l10n.terminalRun),
            ),
            if (_error.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                _error,
                style: theme.bodyMedium?.copyWith(color: scheme.error),
              ),
            ],
            const SizedBox(height: 16),
            Text(l10n.terminalOutput, style: theme.titleSmall),
            const SizedBox(height: 8),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                ),
                child: SingleChildScrollView(
                  child: SelectableText(
                    _output.isEmpty ? l10n.terminalEmpty : _output,
                    style: theme.bodySmall?.copyWith(fontFamily: 'monospace'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
