import 'dart:ui';
import 'package:flutter/material.dart';
import '../utils/context_extensions.dart';

class TwGlassCard extends StatelessWidget {
  const TwGlassCard({super.key, required this.child, this.padding});
  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: context.radius.rounded2xl,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding ?? EdgeInsets.all(context.spacing.xl),
          decoration: BoxDecoration(
            color: context.colors.surfaceGlass,
            borderRadius: context.radius.rounded2xl,
            border: Border.all(color: context.colors.border),
          ),
          child: child,
        ),
      ),
    );
  }
}
