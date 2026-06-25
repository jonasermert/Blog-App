import 'package:flutter/material.dart';
import 'extensions/tw_color_extension.dart';
import 'extensions/tw_radius_extension.dart';
import 'extensions/tw_shadow_extension.dart';
import 'extensions/tw_spacing_extension.dart';
import 'extensions/tw_text_extension.dart';
import 'tokens/tw_typography.dart';

abstract final class AppTheme {
  static ThemeData get dark => _build(Brightness.dark, TwColorExtension.dark);
  static ThemeData get light => _build(Brightness.light, TwColorExtension.light);

  static ThemeData _build(Brightness brightness, TwColorExtension colors) {
    final text = TwTextExtension.from(colors.text, colors.textMuted);
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.background,
      fontFamily: TwTypography.fontFamily,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: colors.primary,
        onPrimary: colors.onPrimary,
        secondary: colors.primaryHover,
        onSecondary: colors.onPrimary,
        error: colors.destructive,
        onError: Colors.white,
        surface: colors.surface,
        onSurface: colors.text,
      ),
      appBarTheme: AppBarTheme(backgroundColor: colors.background, foregroundColor: colors.text, elevation: 0, centerTitle: false),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceElevated,
        hintStyle: text.bodySm.copyWith(color: colors.textSubtle),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide(color: colors.border)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide(color: colors.border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide(color: colors.primary)),
      ),
      dividerTheme: DividerThemeData(color: colors.border),
      extensions: <ThemeExtension<dynamic>>[
        colors,
        TwSpacingExtension.standard,
        TwRadiusExtension.standard,
        TwShadowExtension.standard,
        text,
      ],
    );
  }
}
