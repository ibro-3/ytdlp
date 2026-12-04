import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/fdroid.dart';
import '../../../core/l10n.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/connected_button_group.dart';
import '../application/settings_controller.dart';
import '../data/app_settings.dart';
import '../data/cookie_repository.dart';

final cookieRepositoryProvider = Provider<CookieRepository>(
  (ref) => CookieRepository(),
);

/// Extracts the selected YouTube player client from a raw extractor-args
/// string so the preset chips stay in sync with manual edits.
String _playerClient(String extractorArgs) {
  final match = RegExp(r'youtube:player_client=([a-z_]+)')
      .firstMatch(extractorArgs);
  final client = match?.group(1) ?? '';
  return const ['web', 'android', 'mweb', 'tv_embedded'].contains(client)
      ? client
      : '';
}

/// All advanced options in one scrollable, sectioned screen. Each section can
/// be reset independently without touching the other groups.
class OptionsScreen extends ConsumerWidget {
  const OptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final l10n = l10nOf(context);
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context).textTheme;

    Widget section({
      required String title,
      required List<Widget> children,
      VoidCallback? onReset,
    }) {
      return Container(
        padding: const EdgeInsets.all(AppTokens.radiusLg),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: AppType.titleMediumEmphasized.copyWith(
                    color: scheme.primary,
                  ),
                ),
                const Spacer(),
                if (onReset != null)
                  TextButton(
                    onPressed: onReset,
                    child: Text(l10n.resetSection),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      );
    }

    Widget toggle({
      required String title,
      required bool value,
      required ValueChanged<bool> onChanged,
      String? subtitle,
    }) => SwitchListTile(
      dense: true,
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle),
      value: value,
      onChanged: onChanged,
    );

    Widget text({
      required String label,
      required String value,
      required ValueChanged<String> onChanged,
      int maxLines = 1,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextField(
        controller: TextEditingController(text: value),
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        onChanged: onChanged,
      ),
    );

    Widget number({
      required String label,
      required int value,
      required ValueChanged<int> onChanged,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextField(
        controller: TextEditingController(text: value == 0 ? '' : '$value'),
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        onChanged: (v) => onChanged(int.tryParse(v) ?? 0),
      ),
    );

    Widget choice({
      required String label,
      required String value,
      required List<(String, String)> options,
      required ValueChanged<String> onChanged,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: theme.titleSmall),
          const SizedBox(height: 8),
          ConnectedButtonGroup<String>(
            options: options,
            selected: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );

    final behavior = settings.behavior;
    final processing = settings.processing;
    final network = settings.network;
    final format = settings.format;
    final updating = settings.updating;

    final sections = <Widget>[
      section(
        title: l10n.downloadSettings,
        onReset: () => notifier.update(
          (s) => s.copyWith(behavior: const BehaviorSettings()),
        ),
        children: [
          choice(
            label: l10n.preferredType,
            value: behavior.preferredDownloadType,
            options: [
              ('video', l10n.typeVideo),
              ('audio', l10n.typeAudio),
              if (settings.commandTemplates.isNotEmpty)
                ('command', l10n.typeCommand),
            ],
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                behavior: s.behavior.copyWith(preferredDownloadType: v),
              ),
            ),
          ),
          toggle(
            title: l10n.rememberType,
            value: behavior.rememberDownloadType,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                behavior: s.behavior.copyWith(rememberDownloadType: v),
              ),
            ),
          ),
          toggle(
            title: l10n.showDownloadCardSetting,
            value: behavior.showDownloadCard,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                behavior: s.behavior.copyWith(showDownloadCard: v),
              ),
            ),
          ),
          choice(
            label: l10n.duplicateModeSetting,
            value: behavior.duplicateMode,
            options: [
              ('off', l10n.duplicateOff),
              ('urlType', l10n.duplicateUrlType),
              ('fullConfig', l10n.duplicateFullConfig),
              ('archive', l10n.duplicateArchive),
            ],
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(behavior: s.behavior.copyWith(duplicateMode: v)),
            ),
          ),
          if (behavior.duplicateMode == 'archive')
            text(
              label: l10n.archivePath,
              value: behavior.archivePath,
              onChanged: (v) => notifier.update(
                (s) =>
                    s.copyWith(behavior: s.behavior.copyWith(archivePath: v)),
              ),
            ),
          toggle(
            title: l10n.abortOnErrorSetting,
            value: behavior.abortOnError,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(behavior: s.behavior.copyWith(abortOnError: v)),
            ),
          ),
          toggle(
            title: l10n.overwritesSetting,
            value: behavior.overwrites,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(behavior: s.behavior.copyWith(overwrites: v)),
            ),
          ),
          toggle(
            title: l10n.logDownloadsSetting,
            value: behavior.logDownloads,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(behavior: s.behavior.copyWith(logDownloads: v)),
            ),
          ),
          number(
            label: l10n.delayMin,
            value: behavior.delayMinSeconds,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(behavior: s.behavior.copyWith(delayMinSeconds: v)),
            ),
          ),
          number(
            label: l10n.delayMax,
            value: behavior.delayMaxSeconds,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(behavior: s.behavior.copyWith(delayMaxSeconds: v)),
            ),
          ),
          toggle(
            title: l10n.scheduleWindowSetting,
            value: behavior.scheduleWindow,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(behavior: s.behavior.copyWith(scheduleWindow: v)),
            ),
          ),
          if (behavior.scheduleWindow) ...[
            text(
              label: l10n.windowStart,
              value: behavior.windowStart,
              onChanged: (v) => notifier.update(
                (s) =>
                    s.copyWith(behavior: s.behavior.copyWith(windowStart: v)),
              ),
            ),
            text(
              label: l10n.windowEnd,
              value: behavior.windowEnd,
              onChanged: (v) => notifier.update(
                (s) => s.copyWith(behavior: s.behavior.copyWith(windowEnd: v)),
              ),
            ),
          ],
          toggle(
            title: l10n.meteredGuard,
            value: behavior.meteredNetworkGuard,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                behavior: s.behavior.copyWith(meteredNetworkGuard: v),
              ),
            ),
          ),
          choice(
            label: l10n.cleanupCadence,
            value: behavior.cleanupCadence,
            options: const [
              ('', 'Off'),
              ('daily', 'Daily'),
              ('weekly', 'Weekly'),
              ('monthly', 'Monthly'),
            ],
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(behavior: s.behavior.copyWith(cleanupCadence: v)),
            ),
          ),
          choice(
            label: l10n.preferredSearchEngine,
            value: behavior.preferredSearchEngine,
            options: const [
              ('youtube', 'YouTube'),
              ('youtubeMusic', 'YouTube Music'),
              ('soundcloud', 'SoundCloud'),
              ('bilibili', 'Bilibili'),
            ],
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                behavior: s.behavior.copyWith(preferredSearchEngine: v),
              ),
            ),
          ),
          number(
            label: l10n.searchCount,
            value: behavior.searchCount,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                behavior: s.behavior.copyWith(searchCount: v.clamp(1, 50)),
              ),
            ),
          ),
          toggle(
            title: l10n.hideThumbnails,
            value: behavior.hideThumbnails,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(behavior: s.behavior.copyWith(hideThumbnails: v)),
            ),
          ),
          toggle(
            title: l10n.checkClipboardSetting,
            value: behavior.checkClipboard,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(behavior: s.behavior.copyWith(checkClipboard: v)),
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.tune),
            title: Text(l10n.downloadCardSections),
            subtitle: Text(l10n.downloadCardSectionsHint),
            onTap: () => _showCardSections(context, ref),
          ),
        ],
      ),
      section(
        title: l10n.processingSettings,
        onReset: () => notifier.update(
          (s) => s.copyWith(processing: const ProcessingSettings()),
        ),
        children: [
          for (final entry in <(String, bool, ValueChanged<bool>)>[
            (
              l10n.embedMetadataOption,
              processing.embedMetadata,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(embedMetadata: v),
                ),
              ),
            ),
            (
              l10n.writeDescriptionSetting,
              processing.writeDescription,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(writeDescription: v),
                ),
              ),
            ),
            (
              l10n.writeInfoJsonSetting,
              processing.writeInfoJson,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(writeInfoJson: v),
                ),
              ),
            ),
            (
              l10n.splitChaptersSetting,
              processing.splitChapters,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(splitChapters: v),
                ),
              ),
            ),
            (
              l10n.mtimeSetting,
              processing.mtime,
              (v) => notifier.update(
                (s) => s.copyWith(processing: s.processing.copyWith(mtime: v)),
              ),
            ),
            (
              l10n.embedSubsOption,
              processing.embedSubs,
              (v) => notifier.update(
                (s) =>
                    s.copyWith(processing: s.processing.copyWith(embedSubs: v)),
              ),
            ),
            (
              l10n.writeSubsOption,
              processing.writeSubs,
              (v) => notifier.update(
                (s) =>
                    s.copyWith(processing: s.processing.copyWith(writeSubs: v)),
              ),
            ),
            (
              l10n.writeAutoSubsSetting,
              processing.writeAutoSubs,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(writeAutoSubs: v),
                ),
              ),
            ),
            (
              l10n.embedThumbnailOption,
              processing.embedThumbnail,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(embedThumbnail: v),
                ),
              ),
            ),
            (
              l10n.writeThumbnailSetting,
              processing.writeThumbnail,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(writeThumbnail: v),
                ),
              ),
            ),
            (
              l10n.addChaptersOption,
              processing.addChapters,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(addChapters: v),
                ),
              ),
            ),
            (
              l10n.forceKeyframesSetting,
              processing.forceKeyframesAtCuts,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(forceKeyframesAtCuts: v),
                ),
              ),
            ),
            (
              l10n.liveFromStartSetting,
              processing.liveFromStart,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(liveFromStart: v),
                ),
              ),
            ),
            (
              l10n.waitForVideoSetting,
              processing.waitForVideo,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(waitForVideo: v),
                ),
              ),
            ),
            (
              l10n.sponsorBlockOption,
              processing.sponsorBlock,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(sponsorBlock: v),
                ),
              ),
            ),
            (
              l10n.remuxOnlySetting,
              processing.remuxOnly,
              (v) => notifier.update(
                (s) =>
                    s.copyWith(processing: s.processing.copyWith(remuxOnly: v)),
              ),
            ),
            (
              l10n.alsoAudioSetting,
              processing.alsoDownloadAudio,
              (v) => notifier.update(
                (s) => s.copyWith(
                  processing: s.processing.copyWith(alsoDownloadAudio: v),
                ),
              ),
            ),
          ])
            toggle(title: entry.$1, value: entry.$2, onChanged: entry.$3),
          text(
            label: l10n.subLanguages,
            value: processing.subLangs,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(processing: s.processing.copyWith(subLangs: v)),
            ),
          ),
          text(
            label: l10n.subtitleFormat,
            value: processing.subFormat,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(processing: s.processing.copyWith(subFormat: v)),
            ),
          ),
          text(
            label: l10n.thumbnailFormatSetting,
            value: processing.thumbnailFormat,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                processing: s.processing.copyWith(thumbnailFormat: v),
              ),
            ),
          ),
          text(
            label: l10n.sponsorBlockCategories,
            value: processing.sponsorBlockCategories,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                processing: s.processing.copyWith(sponsorBlockCategories: v),
              ),
            ),
          ),
          text(
            label: l10n.sponsorBlockApi,
            value: processing.sponsorBlockApi,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                processing: s.processing.copyWith(sponsorBlockApi: v),
              ),
            ),
          ),
          text(
            label: l10n.downloadSections,
            value: processing.downloadSections,
            maxLines: 3,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                processing: s.processing.copyWith(downloadSections: v),
              ),
            ),
          ),
          text(
            label: l10n.cropSetting,
            value: processing.crop,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(processing: s.processing.copyWith(crop: v)),
            ),
          ),
          number(
            label: l10n.waitForVideoMin,
            value: processing.waitForVideoMinutes,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                processing: s.processing.copyWith(waitForVideoMinutes: v),
              ),
            ),
          ),
          number(
            label: l10n.waitForVideoMax,
            value: processing.waitForVideoMaxMinutes,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                processing: s.processing.copyWith(waitForVideoMaxMinutes: v),
              ),
            ),
          ),
          text(
            label: l10n.audioFormatSetting,
            value: processing.audioFormat,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(processing: s.processing.copyWith(audioFormat: v)),
            ),
          ),
          number(
            label: l10n.audioBitrateSetting,
            value: processing.audioBitrate,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                processing: s.processing.copyWith(audioBitrate: v),
              ),
            ),
          ),
          text(
            label: l10n.videoFormatSetting,
            value: processing.videoFormat,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(processing: s.processing.copyWith(videoFormat: v)),
            ),
          ),
          text(
            label: l10n.downloadContainer,
            value: processing.container,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(processing: s.processing.copyWith(container: v)),
            ),
          ),
        ],
      ),
      section(
        title: l10n.networkSettings,
        onReset: () => notifier.update(
          (s) => s.copyWith(network: const NetworkSettings()),
        ),
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.cookie_outlined),
            title: Text(l10n.cookiesTitle),
            subtitle: Text(l10n.cookiesSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/cookies'),
          ),
          toggle(
            title: l10n.useCookiesSetting,
            value: network.useCookies,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(useCookies: v)),
            ),
          ),
          text(
            label: l10n.cookieProfile,
            value: network.cookiesPath,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(cookiesPath: v)),
            ),
          ),
          text(
            label: l10n.cookiesFromBrowser,
            value: network.cookiesFromBrowser,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                network: s.network.copyWith(cookiesFromBrowser: v),
              ),
            ),
          ),
          text(
            label: l10n.usernameSetting,
            value: network.username,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(username: v)),
            ),
          ),
          text(
            label: l10n.passwordSetting,
            value: network.password,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(password: v)),
            ),
          ),
          text(
            label: l10n.videoPasswordSetting,
            value: network.videoPassword,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(videoPassword: v)),
            ),
          ),
          choice(
            label: l10n.youtubePlayerClient,
            value: _playerClient(network.extractorArgs),
            options: const [
              ('', 'Default'),
              ('web', 'Web'),
              ('android', 'Android'),
              ('mweb', 'Mobile web'),
              ('tv_embedded', 'TV embedded'),
            ],
            onChanged: (client) => notifier.update(
              (s) => s.copyWith(
                network: s.network.copyWith(
                  extractorArgs: client.isEmpty
                      ? ''
                      : 'youtube:player_client=$client',
                ),
              ),
            ),
          ),
          text(
            label: l10n.extractorArgsSetting,
            value: network.extractorArgs,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(extractorArgs: v)),
            ),
          ),
          text(
            label: l10n.proxyUrl,
            value: network.proxy,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(proxy: v)),
            ),
          ),
          text(
            label: l10n.userAgent,
            value: network.userAgent,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(userAgent: v)),
            ),
          ),
          text(
            label: l10n.customHeaders,
            value: network.headers,
            maxLines: 3,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(headers: v)),
            ),
          ),
          text(
            label: l10n.limitRate,
            value: network.limitRate,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(limitRate: v)),
            ),
          ),
          text(
            label: l10n.bufferSize,
            value: network.bufferSize,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(bufferSize: v)),
            ),
          ),
          number(
            label: l10n.socketTimeoutSetting,
            value: network.socketTimeout,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(socketTimeout: v)),
            ),
          ),
          number(
            label: l10n.concurrentFragmentsSetting,
            value: network.concurrentFragments,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                network: s.network.copyWith(concurrentFragments: v),
              ),
            ),
          ),
          number(
            label: l10n.sleepIntervalSetting,
            value: network.sleepInterval,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(sleepInterval: v)),
            ),
          ),
          number(
            label: l10n.maxSleepIntervalSetting,
            value: network.maxSleepInterval,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(network: s.network.copyWith(maxSleepInterval: v)),
            ),
          ),
          number(
            label: l10n.maxDownloadsSetting,
            value: network.maxDownloads,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(maxDownloads: v)),
            ),
          ),
          toggle(
            title: l10n.forceIpv4Setting,
            value: network.forceIpv4,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(forceIpv4: v)),
            ),
          ),
          toggle(
            title: l10n.geoBypassSetting,
            value: network.geoBypass,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(geoBypass: v)),
            ),
          ),
          text(
            label: l10n.matchFiltersSetting,
            value: network.matchFilters,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(matchFilters: v)),
            ),
          ),
          text(
            label: l10n.playlistItemsSetting,
            value: network.playlistItems,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(network: s.network.copyWith(playlistItems: v)),
            ),
          ),
        ],
      ),
      section(
        title: l10n.formatSettings,
        onReset: () =>
            notifier.update((s) => s.copyWith(format: const FormatSettings())),
        children: [
          choice(
            label: l10n.formatOrder,
            value: format.formatOrder,
            options: const [
              ('size', 'Size'),
              ('container', 'Container'),
              ('codec', 'Codec'),
              ('id', 'ID'),
            ],
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(format: s.format.copyWith(formatOrder: v)),
            ),
          ),
          choice(
            label: l10n.formatFilter,
            value: format.formatFilter,
            options: [
              ('all', l10n.allFormats),
              ('suggested', l10n.formatFilterSuggested),
              ('smallestPerResolution', l10n.formatFilterSmallest),
            ],
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(format: s.format.copyWith(formatFilter: v)),
            ),
          ),
          toggle(
            title: l10n.updateFormatsOnOpen,
            value: format.updateFormatsOnOpen,
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(format: s.format.copyWith(updateFormatsOnOpen: v)),
            ),
          ),
        ],
      ),
      section(
        title: l10n.updatingSettings,
        onReset: () => notifier.update(
          (s) => s.copyWith(updating: const UpdatingSettings()),
        ),
        children: [
          choice(
            label: l10n.updateChannel,
            value: updating.updateChannel,
            options: [
              ('stable', l10n.channelStable),
              ('nightly', l10n.channelNightly),
              ('master', l10n.channelMaster),
              for (final custom in updating.customChannels)
                (custom.name, custom.name),
            ],
            onChanged: (v) => notifier.update(
              (s) =>
                  s.copyWith(updating: s.updating.copyWith(updateChannel: v)),
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.add_link),
            title: Text(l10n.customChannels),
            subtitle: Text(l10n.customChannelHint),
            trailing: IconButton(
              icon: const Icon(Icons.add),
              tooltip: l10n.addChannel,
              onPressed: () => _showChannelEditor(context, ref),
            ),
          ),
          for (final custom in updating.customChannels)
            ListTile(
              dense: true,
              title: Text(custom.name),
              subtitle: Text(custom.repo),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.check_circle_outline),
                    tooltip: l10n.channelStable,
                    onPressed: () => notifier.update(
                      (s) => s.copyWith(
                        updating: s.updating.copyWith(
                          updateChannel: custom.name,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: l10n.deleteChannel,
                    onPressed: () => notifier.update(
                      (s) => s.copyWith(
                        updating: s.updating.copyWith(
                          customChannels: s.updating.customChannels
                              .where((c) => c.name != custom.name)
                              .toList(),
                          updateChannel: s.updating.updateChannel == custom.name
                              ? 'stable'
                              : s.updating.updateChannel,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (!kFdroid) ...[
            toggle(
              title: l10n.autoUpdate,
              value: updating.autoUpdate,
              onChanged: (v) => notifier.update(
                (s) => s.copyWith(updating: s.updating.copyWith(autoUpdate: v)),
              ),
            ),
            toggle(
              title: l10n.updateWhileDownloading,
              value: updating.updateWhileDownloading,
              onChanged: (v) => notifier.update(
                (s) => s.copyWith(
                  updating: s.updating.copyWith(updateWhileDownloading: v),
                ),
              ),
            ),
          ],
          toggle(
            title: l10n.includePrerelease,
            value: updating.includePrerelease,
            onChanged: (v) => notifier.update(
              (s) => s.copyWith(
                updating: s.updating.copyWith(includePrerelease: v),
              ),
            ),
          ),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.allOptions),
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTokens.wideMargin,
          vertical: 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < sections.length; i++) ...[
              if (i > 0) const SizedBox(height: 24),
              sections[i],
            ],
          ],
        ),
      ),
    );
  }
}

Future<void> _showChannelEditor(BuildContext context, WidgetRef ref) async {
  final l10n = l10nOf(context);
  final name = TextEditingController();
  final repo = TextEditingController();
  final saved = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.addChannel),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: name,
            decoration: InputDecoration(
              labelText: l10n.channelName,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: repo,
            decoration: InputDecoration(
              labelText: l10n.channelRepo,
              hintText: 'owner/repository',
              border: const OutlineInputBorder(),
            ),
          ),
        ],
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
  if (saved != true || !context.mounted) return;
  final channelName = name.text.trim();
  final channelRepo = repo.text.trim();
  if (channelName.isEmpty || channelRepo.isEmpty) return;
  await ref
      .read(settingsProvider.notifier)
      .update(
        (s) => s.copyWith(
          updating: s.updating.copyWith(
            customChannels: [
              ...s.updating.customChannels.where((c) => c.name != channelName),
              UpdateChannel(name: channelName, repo: channelRepo),
            ],
          ),
        ),
      );
}

void _showCardSections(BuildContext context, WidgetRef ref) {
  final l10n = l10nOf(context);
  final settings = ref.read(settingsProvider);
  final sections = settings.behavior.downloadCardSections;
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.downloadCardSections),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final entry in [
              ('title', l10n.downloadTitleField),
              ('author', l10n.downloadAuthorField),
              ('container', l10n.downloadContainer),
              ('adjustAudio', l10n.cardSectionAudio),
              ('adjustVideo', l10n.cardSectionVideo),
              ('templates', l10n.templatesSection),
            ])
              CheckboxListTile(
                dense: true,
                title: Text(entry.$2),
                value: sections.isEmpty || sections.contains(entry.$1),
                onChanged: (value) {
                  final updated = {...sections};
                  if (value ?? false) {
                    updated.add(entry.$1);
                  } else {
                    updated.remove(entry.$1);
                  }
                  ref
                      .read(settingsProvider.notifier)
                      .update(
                        (s) => s.copyWith(
                          behavior: s.behavior.copyWith(
                            downloadCardSections: updated.toList(),
                          ),
                        ),
                      );
                },
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
      ],
    ),
  );
}
