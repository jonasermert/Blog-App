import 'package:flutter/material.dart';
import '../tokens/tw_colors.dart';

@immutable
class TwColorExtension extends ThemeExtension<TwColorExtension> {
  const TwColorExtension({
    required this.background,
    required this.backgroundMuted,
    required this.surface,
    required this.surfaceElevated,
    required this.surfaceGlass,
    required this.border,
    required this.borderStrong,
    required this.text,
    required this.textMuted,
    required this.textSubtle,
    required this.primary,
    required this.primaryHover,
    required this.onPrimary,
    required this.success,
    required this.warning,
    required this.destructive,
  });

  final Color background;
  final Color backgroundMuted;
  final Color surface;
  final Color surfaceElevated;
  final Color surfaceGlass;
  final Color border;
  final Color borderStrong;
  final Color text;
  final Color textMuted;
  final Color textSubtle;
  final Color primary;
  final Color primaryHover;
  final Color onPrimary;
  final Color success;
  final Color warning;
  final Color destructive;

  static const dark = TwColorExtension(
    background: Color(0xFF050607),
    backgroundMuted: Color(0xFF090B0D),
    surface: Color(0xFF0B0D0F),
    surfaceElevated: Color(0xFF111418),
    surfaceGlass: Color(0x141FFFFFFF),
    border: Color(0xFF24272B),
    borderStrong: Color(0xFF34383F),
    text: Color(0xFFF4F4F1),
    textMuted: Color(0xFFA6A6A0),
    textSubtle: Color(0xFF73736D),
    primary: Color(0xFFE8F1D4),
    primaryHover: Color(0xFFD9F99D),
    onPrimary: Color(0xFF050607),
    success: TwColors.emerald400,
    warning: TwColors.amber400,
    destructive: TwColors.red500,
  );

  static const light = TwColorExtension(
    background: Color(0xFFF7F8F3),
    backgroundMuted: Color(0xFFEFF2E9),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFFDFDF9),
    surfaceGlass: Color(0x99FFFFFF),
    border: Color(0xFFDDE3D3),
    borderStrong: Color(0xFFC5CEBC),
    text: Color(0xFF10130F),
    textMuted: Color(0xFF5E6658),
    textSubtle: Color(0xFF8A9381),
    primary: Color(0xFF263618),
    primaryHover: Color(0xFF3F5F23),
    onPrimary: Color(0xFFFFFFFF),
    success: Color(0xFF047857),
    warning: Color(0xFFB45309),
    destructive: Color(0xFFDC2626),
  );

  @override
  TwColorExtension copyWith({
    Color? background,
    Color? backgroundMuted,
    Color? surface,
    Color? surfaceElevated,
    Color? surfaceGlass,
    Color? border,
    Color? borderStrong,
    Color? text,
    Color? textMuted,
    Color? textSubtle,
    Color? primary,
    Color? primaryHover,
    Color? onPrimary,
    Color? success,
    Color? warning,
    Color? destructive,
  }) => TwColorExtension(
        background: background ?? this.background,
        backgroundMuted: backgroundMuted ?? this.backgroundMuted,
        surface: surface ?? this.surface,
        surfaceElevated: surfaceElevated ?? this.surfaceElevated,
        surfaceGlass: surfaceGlass ?? this.surfaceGlass,
        border: border ?? this.border,
        borderStrong: borderStrong ?? this.borderStrong,
        text: text ?? this.text,
        textMuted: textMuted ?? this.textMuted,
        textSubtle: textSubtle ?? this.textSubtle,
        primary: primary ?? this.primary,
        primaryHover: primaryHover ?? this.primaryHover,
        onPrimary: onPrimary ?? this.onPrimary,
        success: success ?? this.success,
        warning: warning ?? this.warning,
        destructive: destructive ?? this.destructive,
      );

  @override
  TwColorExtension lerp(ThemeExtension<TwColorExtension>? other, double t) {
    if (other is! TwColorExtension) return this;
    return TwColorExtension(
      background: Color.lerp(background, other.background, t)!,
      backgroundMuted: Color.lerp(backgroundMuted, other.backgroundMuted, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      surfaceGlass: Color.lerp(surfaceGlass, other.surfaceGlass, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      text: Color.lerp(text, other.text, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textSubtle: Color.lerp(textSubtle, other.textSubtle, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryHover: Color.lerp(primaryHover, other.primaryHover, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      destructive: Color.lerp(destructive, other.destructive, t)!,
    );
  }
}
