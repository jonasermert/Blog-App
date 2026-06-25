import 'package:flutter/material.dart';
import '../tokens/tw_radius.dart';

@immutable
class TwRadiusExtension extends ThemeExtension<TwRadiusExtension> {
  const TwRadiusExtension({
    this.sm = TwRadius.sm,
    this.md = TwRadius.md,
    this.lg = TwRadius.lg,
    this.xl = TwRadius.xl,
    this.x2l = TwRadius.x2l,
    this.x3l = TwRadius.x3l,
    this.full = TwRadius.full,
  });

  final double sm, md, lg, xl, x2l, x3l, full;
  static const standard = TwRadiusExtension();

  BorderRadius get roundedSm => BorderRadius.circular(sm);
  BorderRadius get roundedMd => BorderRadius.circular(md);
  BorderRadius get roundedLg => BorderRadius.circular(lg);
  BorderRadius get roundedXl => BorderRadius.circular(xl);
  BorderRadius get rounded2xl => BorderRadius.circular(x2l);
  BorderRadius get rounded3xl => BorderRadius.circular(x3l);
  BorderRadius get roundedFull => BorderRadius.circular(full);

  @override
  TwRadiusExtension copyWith({double? sm,double? md,double? lg,double? xl,double? x2l,double? x3l,double? full}) => TwRadiusExtension(sm: sm ?? this.sm, md: md ?? this.md, lg: lg ?? this.lg, xl: xl ?? this.xl, x2l: x2l ?? this.x2l, x3l: x3l ?? this.x3l, full: full ?? this.full);

  @override
  TwRadiusExtension lerp(ThemeExtension<TwRadiusExtension>? other, double t) {
    if (other is! TwRadiusExtension) return this;
    double l(double a,double b)=> a+(b-a)*t;
    return TwRadiusExtension(sm: l(sm, other.sm), md: l(md, other.md), lg: l(lg, other.lg), xl: l(xl, other.xl), x2l: l(x2l, other.x2l), x3l: l(x3l, other.x3l), full: l(full, other.full));
  }
}
