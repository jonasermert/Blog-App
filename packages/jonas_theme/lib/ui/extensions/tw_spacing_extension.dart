import 'package:flutter/material.dart';
import '../tokens/tw_spacing.dart';

@immutable
class TwSpacingExtension extends ThemeExtension<TwSpacingExtension> {
  const TwSpacingExtension({
    this.xs = TwSpacing.xs,
    this.sm = TwSpacing.sm,
    this.md = TwSpacing.md,
    this.lg = TwSpacing.lg,
    this.xl = TwSpacing.xl,
    this.x2l = TwSpacing.x2l,
    this.x3l = TwSpacing.x3l,
    this.x4l = TwSpacing.x4l,
    this.x5l = TwSpacing.x5l,
    this.x6l = TwSpacing.x6l,
  });

  final double xs, sm, md, lg, xl, x2l, x3l, x4l, x5l, x6l;

  static const standard = TwSpacingExtension();

  @override
  TwSpacingExtension copyWith({double? xs,double? sm,double? md,double? lg,double? xl,double? x2l,double? x3l,double? x4l,double? x5l,double? x6l}) => TwSpacingExtension(
    xs: xs ?? this.xs, sm: sm ?? this.sm, md: md ?? this.md, lg: lg ?? this.lg, xl: xl ?? this.xl, x2l: x2l ?? this.x2l, x3l: x3l ?? this.x3l, x4l: x4l ?? this.x4l, x5l: x5l ?? this.x5l, x6l: x6l ?? this.x6l,
  );

  @override
  TwSpacingExtension lerp(ThemeExtension<TwSpacingExtension>? other, double t) {
    if (other is! TwSpacingExtension) return this;
    return TwSpacingExtension(
      xs: lerpDouble(xs, other.xs, t), sm: lerpDouble(sm, other.sm, t), md: lerpDouble(md, other.md, t), lg: lerpDouble(lg, other.lg, t), xl: lerpDouble(xl, other.xl, t), x2l: lerpDouble(x2l, other.x2l, t), x3l: lerpDouble(x3l, other.x3l, t), x4l: lerpDouble(x4l, other.x4l, t), x5l: lerpDouble(x5l, other.x5l, t), x6l: lerpDouble(x6l, other.x6l, t),
    );
  }

  static double lerpDouble(double a, double b, double t) => a + (b - a) * t;
}
