import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

/// M3 design tokens used by this app.
///
/// Source contract: every value here is copied from the M3 Expressive
/// references bundled with the m3-expressive skill (`references/tokens.md`,
/// `references/component-tokens.md`). Anything that is a product-level choice
/// rather than an M3 value is labelled `design decision` in a comment.
abstract final class AppTokens {
  // Corner radius scale — 10 steps (M3, tokens.md).
  static const double radiusNone = 0;
  static const double radiusXs = 4;
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusLgIncreased = 20;
  static const double radiusXl = 28;
  static const double radiusXlIncreased = 32;
  static const double radiusXxl = 48;

  static const BorderRadius radiusFull = BorderRadius.all(Radius.circular(720));

  // Optical roundness: inner = outer - padding (M3, tokens.md).
  // The URL container is 28dp with 16dp padding, so the field inside is 12dp.
  static const double urlContainerRadius = radiusXl; // 28dp (M3)
  static const double urlContainerPadding = radiusLg; // 16dp (design decision)
  static const double urlFieldRadius =
      urlContainerRadius - urlContainerPadding; // 12dp (M3 rule)

  // Cards: M3 assigns `ContainerShape = CornerMedium` (12dp) to all three
  // card variants; a smaller step than 28dp keeps dense content from clipping.
  static const double cardRadius = radiusMd; // 12dp
  static const double thumbnailRadius = radiusMd; // 12dp

  // Sheets and lists (M3, components/containment.md).
  static const double bottomSheetRadius = radiusXl; // 28dp top corners
  static const double sideSheetRadius = radiusLg; // 16dp
  static const double sheetMaxWidth = 640;
  // M3 (components/containment.md): a modal sheet's initial position is
  // capped at 50% of the window height; its contents scroll internally.
  static const double modalSheetInitialHeightFactor = 0.5;
  static const double sideSheetMaxWidth = 400;
  // Design decision (not in M3): cap scroll-controlled picker sheets at this
  // share of the available height so the window behind them stays visible.
  static const double pickerSheetMaxHeightFactor = 0.85;
  static const double listItemHeight = 72;
  static const double loadingIndicatorSize = 48;

  // Extended FAB sizes (M3, components/fabs.md) — design decision: the app
  // uses a filled button for the URL form's primary action, not a FAB.
  static const double buttonHeight = 40; // M3 default button height

  // Linear progress indicator geometry (M3, component-tokens.md).
  static const double progressThickness = 4;

  // Layout (M3, layout.md).
  static const double compactMargin = 16;
  static const double wideMargin = 24;
  // The five M3 window-size breakpoints (layout.md).
  static const int mediumBreakpoint = 600;
  static const int wideBreakpoint = 840; // expanded
  static const int largeBreakpoint = 1200;
  static const int extraLargeBreakpoint = 1600;
  static const double paneSpacer = 24;
  static const double supportingPaneWidth = 360; // expanded default (M3)
  static const double fixedPaneWidthLarge = 412; // large / extra-large (M3)
  // "My design decision (not in M3)": minimum widths that keep both panes
  // usable while a user drags the handle.
  static const double paneMinWidth = 240;
  static const double paneMinPrimaryWidth = 420;

  /// Snaps a dragged pane width to the breakpoint default or the widest the
  /// available space allows (M3, layout.md: drag handles snap to 360/412dp and
  /// can fully collapse a fixed pane).
  static double snapPaneWidth({
    required double width,
    required double defaultWidth,
    required double maxWidth,
  }) {
    final lower = maxWidth < paneMinWidth
        ? maxWidth
        : defaultWidth.clamp(paneMinWidth, maxWidth);
    final candidates = <double>{lower, maxWidth};
    var best = candidates.first;
    for (final candidate in candidates) {
      if ((candidate - width).abs() < (best - width).abs()) best = candidate;
    }
    return best;
  }

  // My design decision (not in M3): cap the form column so it stays readable
  // on very wide desktops instead of stretching across the whole window.
  static const double primaryPaneMaxWidth = 800;
  // My design decision (not in M3): a fixed supporting pane never takes more
  // than this share of the space left after margins and the pane spacer, so
  // the primary form is not squeezed at the low end of the expanded range.
  static const double supportingPaneMaxFraction = 0.45;

  // Connected button group inner padding (M3, components/buttons.md).
  static const double connectedGroupGap = 2;
  // Design decision (not in M3): below this local pane width the segments
  // share one row instead of wrapping.
  static const double connectedGroupBreakpoint = 480;

  // Thumbnail tiles — design decision (not in M3): sizes used by the metadata
  // card and the library row.
  static const double thumbnailSizeLarge = 64;
  static const double thumbnailSizeMedium = 48;

  // Design decision (not an M3 token): brand seed for ColorScheme.fromSeed
  // when dynamic color is unavailable. Kept with the other design tokens.
  static const Color seedColor = Color(0xFF6750A4);
}

/// Emphasized type scale.
///
/// Flutter's `Typography.material2021` provides the baseline scale but no
/// emphasized variants. These are the exact M3 emphasized token values from
/// `tokens.md`: same size and line height as baseline, heavier weight and
/// slightly different tracking. Emphasized styles are the exception, used for
/// selection, actions, headlines and status badges — never the whole scale.
abstract final class AppType {
  static TextStyle _style({
    required double size,
    required double lineHeight,
    required double tracking,
    required FontWeight weight,
    Color? color,
  }) {
    return TextStyle(
      fontSize: size,
      height: lineHeight / size,
      letterSpacing: tracking,
      fontWeight: weight,
      color: color,
      decoration: TextDecoration.none,
    );
  }

  /// Display small emphasized: 36sp / 44sp / 0sp / Medium.
  static final TextStyle displaySmallEmphasized = _style(
    size: 36,
    lineHeight: 44,
    tracking: 0,
    weight: FontWeight.w500,
  );

  /// Headline small emphasized: 24sp / 32sp / 0sp / Medium.
  static final TextStyle headlineSmallEmphasized = _style(
    size: 24,
    lineHeight: 32,
    tracking: 0,
    weight: FontWeight.w500,
  );

  /// Title medium emphasized: 16sp / 24sp / 0.15sp / Bold.
  static final TextStyle titleMediumEmphasized = _style(
    size: 16,
    lineHeight: 24,
    tracking: 0.15,
    weight: FontWeight.w700,
  );

  /// Label large emphasized: 14sp / 20sp / 0.1sp / Bold.
  static final TextStyle labelLargeEmphasized = _style(
    size: 14,
    lineHeight: 20,
    tracking: 0.1,
    weight: FontWeight.w700,
  );

  /// Label medium emphasized: 12sp / 16sp / 0.5sp / Bold.
  static final TextStyle labelMediumEmphasized = _style(
    size: 12,
    lineHeight: 16,
    tracking: 0.5,
    weight: FontWeight.w700,
  );

  /// Title large emphasized: 22sp / 28sp / 0sp / Medium.
  static final TextStyle titleLargeEmphasized = _style(
    size: 22,
    lineHeight: 28,
    tracking: 0,
    weight: FontWeight.w500,
  );

  /// Body medium emphasized: 14sp / 20sp / 0.25sp / Medium.
  static final TextStyle bodyMediumEmphasized = _style(
    size: 14,
    lineHeight: 20,
    tracking: 0.25,
    weight: FontWeight.w500,
  );
}

/// Motion.
///
/// Flutter 3.50's `material_ui` package exposes the real Material spring
/// tokens through `Springs` (`package:material_ui/material_ui.dart`), so we use
/// those directly rather than hand-authored durations. Expressive spatial
/// springs bounce; effects springs (color/opacity) never overshoot.
abstract final class AppMotion {
  static SpringDescription get spatial => Springs.expressiveDefaultSpatial;
  static SpringDescription get effects => Springs.expressiveDefaultEffects;

  /// Drives an [AnimationController] with a Material spring.
  static SpringSimulation simulation({
    required SpringDescription spring,
    required double from,
    required double to,
  }) {
    return SpringSimulation(spring, from, to, 0);
  }
}
