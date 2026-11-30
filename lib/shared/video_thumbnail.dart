import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_tokens.dart';
import '../features/settings/application/settings_controller.dart';

/// Small, reusable thumbnail with an M3-coloured fallback and a network-error
/// placeholder. Respects the global "hide thumbnails" preference.
class VideoThumbnail extends StatelessWidget {
  const VideoThumbnail({
    super.key,
    this.url,
    this.size = 56,
    this.icon = Icons.movie_outlined,
  });

  final String? url;
  final double size;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    bool hidden;
    try {
      hidden = ProviderScope.containerOf(context)
          .read(settingsProvider)
          .behavior
          .hideThumbnails;
    } on Object {
      hidden = false;
    }
    final placeholder = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppTokens.thumbnailRadius),
      ),
      child: Icon(icon, color: scheme.onPrimaryContainer),
    );
    if (hidden || url == null || url!.isEmpty) return placeholder;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppTokens.thumbnailRadius),
      child: Image.network(
        url!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => placeholder,
      ),
    );
  }
}
