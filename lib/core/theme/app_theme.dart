import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:material_ui/material_ui.dart';

import 'app_tokens.dart';

/// Builds the app's M3 (Expressive) theme.
abstract final class AppTheme {
  static ThemeData build({
    required Brightness brightness,
    required ColorScheme? dynamicScheme,
    required bool dynamicColor,
    // M3 contrast level for the seeded scheme: ContrastLevel.standard (0.0),
    // .medium (0.5) or .high (1.0). Ignored when an explicit dynamic
    // `colorScheme` is supplied (it is used directly; nothing regenerates it).
    double contrastLevel = 0.0,
  }) {
    final scheme = dynamicColor && dynamicScheme != null
        ? dynamicScheme
        : ColorScheme.fromSeed(
            seedColor: AppTokens.seedColor,
            brightness: brightness,
            contrastLevel: contrastLevel,
          );

    // Match the type scale to the platform the app is actually running on
    // instead of hard-coding a single desktop platform.
    final baseline = Typography.material2021(
      platform: defaultTargetPlatform,
      colorScheme: scheme,
    );
    // Emphasized styles are the exception, never the whole scale. Keep the
    // baseline roles intact and apply AppType.*Emphasized explicitly where a
    // selection, action, headline or status needs emphasis.
    final baseText = brightness == Brightness.dark
        ? baseline.white
        : baseline.black;
    final textTheme = baseText.copyWith(
      // The hero headline is the one place where an emphasized display style
      // is used as a theme default; other emphasized roles are applied at the
      // widget that needs them.
      displaySmall: AppType.displaySmallEmphasized.apply(
        color: scheme.onSurface,
      ),
      // M3 title medium is Medium weight; material_ui's baseline leaves it
      // unset, so declare the token value explicitly.
      titleMedium: (baseText.titleMedium ?? const TextStyle()).copyWith(
        fontWeight: FontWeight.w500,
      ),
    );

    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      textTheme: textTheme,
      scaffoldBackgroundColor: scheme.surface,
      splashFactory: InkSparkle.splashFactory,
      elevatedButtonTheme: ElevatedButtonThemeData(
        // Opt the primary action into the expressive button variant.
        variant: StyleVariant.material3Expressive,
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(64, AppTokens.buttonHeight),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        variant: StyleVariant.material3Expressive,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        ),
      ),
      dividerTheme: DividerThemeData(
        // M3: dividers use outline variant, never outline.
        color: scheme.outlineVariant,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        ),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusLgIncreased),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        // M3: modal bottom sheet has 28dp top corners and a 640dp max width.
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppTokens.bottomSheetRadius),
          ),
        ),
        constraints: const BoxConstraints(maxWidth: AppTokens.sheetMaxWidth),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.secondaryContainer,
        linearMinHeight: AppTokens.progressThickness,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: scheme.surfaceContainer,
        selectedIconTheme: IconThemeData(color: scheme.onSecondaryContainer),
        unselectedIconTheme: IconThemeData(color: scheme.onSurfaceVariant),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainer,
      ),
      visualDensity: VisualDensity.standard,
    );
  }
}
