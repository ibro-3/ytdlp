import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snarf/core/theme/app_theme.dart';
import 'package:snarf/core/theme/app_tokens.dart';

void main() {
  test('builds an M3 light theme with expressive button variants', () {
    final theme = AppTheme.build(
      brightness: Brightness.light,
      dynamicScheme: null,
      dynamicColor: false,
    );

    expect(theme.useMaterial3, isTrue);
    // Emphasized is the exception, not the whole scale: theme roles stay
    // baseline and the emphasized styles are applied explicitly via AppType.
    expect(theme.textTheme.displaySmall?.fontSize, 36);
    expect(AppType.titleMediumEmphasized.fontWeight, FontWeight.w700);
    expect(AppType.bodyMediumEmphasized.fontWeight, FontWeight.w500);
    expect(theme.elevatedButtonTheme.variant, StyleVariant.material3Expressive);
    expect(theme.colorScheme.surface, isNotNull);
  });

  test('keeps M3 token values', () {
    expect(AppTokens.urlContainerRadius, 28);
    expect(AppTokens.urlFieldRadius, 12);
    expect(AppTokens.progressThickness, 4);
    expect(AppTokens.cardRadius, 12);
    expect(AppTokens.bottomSheetRadius, 28);
    expect(AppTokens.wideBreakpoint, 840);
  });
}
