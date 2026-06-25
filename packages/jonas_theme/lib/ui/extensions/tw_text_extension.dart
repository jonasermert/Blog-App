import 'package:flutter/material.dart';
import '../tokens/tw_typography.dart';

@immutable
class TwTextExtension extends ThemeExtension<TwTextExtension> {
  const TwTextExtension({
    required this.label,
    required this.bodySm,
    required this.body,
    required this.bodyLg,
    required this.title,
    required this.headline,
    required this.display,
    required this.displayLg,
  });

  final TextStyle label, bodySm, body, bodyLg, title, headline, display, displayLg;

  static TwTextExtension from(Color text, Color muted) => TwTextExtension(
    label: TwTypography.xs.copyWith(color: muted, fontWeight: TwTypography.fontSemibold, letterSpacing: 1.4),
    bodySm: TwTypography.sm.copyWith(color: muted),
    body: TwTypography.base.copyWith(color: muted),
    bodyLg: TwTypography.lg.copyWith(color: muted),
    title: TwTypography.xl.copyWith(color: text, fontWeight: TwTypography.fontSemibold),
    headline: TwTypography.x3l.copyWith(color: text, fontWeight: TwTypography.fontMedium),
    display: TwTypography.x4l.copyWith(color: text, fontWeight: TwTypography.fontMedium),
    displayLg: TwTypography.x5l.copyWith(color: text, fontWeight: TwTypography.fontMedium),
  );

  @override
  TwTextExtension copyWith({TextStyle? label,TextStyle? bodySm,TextStyle? body,TextStyle? bodyLg,TextStyle? title,TextStyle? headline,TextStyle? display,TextStyle? displayLg}) => TwTextExtension(label: label ?? this.label, bodySm: bodySm ?? this.bodySm, body: body ?? this.body, bodyLg: bodyLg ?? this.bodyLg, title: title ?? this.title, headline: headline ?? this.headline, display: display ?? this.display, displayLg: displayLg ?? this.displayLg);

  @override
  TwTextExtension lerp(ThemeExtension<TwTextExtension>? other, double t) {
    if (other is! TwTextExtension) return this;
    return TwTextExtension(label: TextStyle.lerp(label, other.label, t)!, bodySm: TextStyle.lerp(bodySm, other.bodySm, t)!, body: TextStyle.lerp(body, other.body, t)!, bodyLg: TextStyle.lerp(bodyLg, other.bodyLg, t)!, title: TextStyle.lerp(title, other.title, t)!, headline: TextStyle.lerp(headline, other.headline, t)!, display: TextStyle.lerp(display, other.display, t)!, displayLg: TextStyle.lerp(displayLg, other.displayLg, t)!);
  }
}
