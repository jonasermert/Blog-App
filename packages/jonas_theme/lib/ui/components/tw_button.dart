import 'package:flutter/material.dart';
import '../utils/context_extensions.dart';

enum TwButtonVariant { primary, secondary, ghost }

class TwButton extends StatelessWidget {
  const TwButton._({required this.label, required this.onPressed, required this.variant, this.icon});
  factory TwButton.primary({required String label, required VoidCallback? onPressed, IconData? icon}) => TwButton._(label: label, onPressed: onPressed, variant: TwButtonVariant.primary, icon: icon);
  factory TwButton.secondary({required String label, required VoidCallback? onPressed, IconData? icon}) => TwButton._(label: label, onPressed: onPressed, variant: TwButtonVariant.secondary, icon: icon);
  factory TwButton.ghost({required String label, required VoidCallback? onPressed, IconData? icon}) => TwButton._(label: label, onPressed: onPressed, variant: TwButtonVariant.ghost, icon: icon);

  final String label;
  final VoidCallback? onPressed;
  final TwButtonVariant variant;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final isPrimary = variant == TwButtonVariant.primary;
    final isGhost = variant == TwButtonVariant.ghost;
    final bg = isPrimary ? context.colors.primary : isGhost ? Colors.transparent : context.colors.surfaceElevated;
    final fg = isPrimary ? context.colors.onPrimary : context.colors.text;
    final border = isPrimary ? context.colors.primary : context.colors.border;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: context.radius.roundedFull,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(horizontal: context.spacing.xl, vertical: context.spacing.lg),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: context.radius.roundedFull,
            border: Border.all(color: border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, color: fg, size: 18),
                SizedBox(width: context.spacing.sm),
              ],
              Text(label, style: context.text.bodySm.copyWith(color: fg, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}
