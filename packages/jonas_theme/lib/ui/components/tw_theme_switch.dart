import 'package:flutter/material.dart';
import '../utils/context_extensions.dart';

class TwThemeSwitch extends StatelessWidget {
  const TwThemeSwitch({super.key, required this.isDark, required this.onChanged});
  final bool isDark;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: isDark ? 'Switch to light mode' : 'Switch to dark mode',
      child: InkWell(
        onTap: () => onChanged(!isDark),
        borderRadius: context.radius.roundedFull,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 260),
          width: 76,
          height: 42,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: context.colors.surfaceElevated,
            borderRadius: context.radius.roundedFull,
            border: Border.all(color: context.colors.borderStrong),
          ),
          child: Stack(
            children: [
              AnimatedAlign(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
                alignment: isDark ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(color: context.colors.primary, shape: BoxShape.circle),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: Icon(isDark ? Icons.dark_mode_rounded : Icons.wb_sunny_rounded, key: ValueKey(isDark), size: 18, color: context.colors.onPrimary),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
