import 'package:flutter/material.dart';
import '../tokens/tw_shadows.dart';

@immutable
class TwShadowExtension extends ThemeExtension<TwShadowExtension> {
  const TwShadowExtension({required this.sm, required this.md, required this.lg, required this.glow});
  final List<BoxShadow> sm, md, lg, glow;
  static const standard = TwShadowExtension(sm: TwShadows.sm, md: TwShadows.md, lg: TwShadows.lg, glow: TwShadows.glow);
  @override
  TwShadowExtension copyWith({List<BoxShadow>? sm,List<BoxShadow>? md,List<BoxShadow>? lg,List<BoxShadow>? glow}) => TwShadowExtension(sm: sm ?? this.sm, md: md ?? this.md, lg: lg ?? this.lg, glow: glow ?? this.glow);
  @override
  TwShadowExtension lerp(ThemeExtension<TwShadowExtension>? other, double t) => this;
}
