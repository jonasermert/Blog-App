import 'package:flutter/material.dart';
import '../utils/context_extensions.dart';

class TwCard extends StatelessWidget {
  const TwCard({super.key, required this.child, this.padding, this.onTap, this.glow = false});
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final content = AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: padding ?? EdgeInsets.all(context.spacing.xl),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: context.radius.rounded2xl,
        border: Border.all(color: context.colors.border),
        boxShadow: glow ? context.shadows.glow : context.shadows.sm,
      ),
      child: child,
    );
    if (onTap == null) return content;
    return InkWell(borderRadius: context.radius.rounded2xl, onTap: onTap, child: content);
  }
}
