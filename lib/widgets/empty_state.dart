import 'package:flutter/material.dart';
import 'package:jonas_theme/jonas_theme.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
  });

  final String title;
  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(context.spacing.xl),
        child: TwCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 56, color: context.colors.primary),
              SizedBox(height: context.spacing.lg),
              Text(
                title,
                textAlign: TextAlign.center,
                style: context.text.title.copyWith(
                  color: context.colors.text,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: context.spacing.sm),
              Text(
                message,
                textAlign: TextAlign.center,
                style: context.text.body.copyWith(color: context.colors.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
