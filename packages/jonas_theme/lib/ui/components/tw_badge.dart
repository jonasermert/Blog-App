import 'package:flutter/material.dart';
import '../utils/context_extensions.dart';

class TwBadge extends StatelessWidget {
  const TwBadge({super.key, required this.label, this.icon});
  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.md, vertical: context.spacing.sm),
      decoration: BoxDecoration(
        color: context.colors.surfaceElevated,
        borderRadius: context.radius.roundedFull,
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 14, color: context.colors.primary), SizedBox(width: context.spacing.xs)],
          Text(label.toUpperCase(), style: context.text.label),
        ],
      ),
    );
  }
}
