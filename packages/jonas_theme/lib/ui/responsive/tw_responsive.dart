import 'package:flutter/widgets.dart';
import 'tw_breakpoints.dart';

typedef ResponsiveWidgetBuilder = Widget Function(BuildContext context);

class TwResponsive extends StatelessWidget {
  const TwResponsive({super.key, required this.mobile, this.tablet, this.desktop});
  final ResponsiveWidgetBuilder mobile;
  final ResponsiveWidgetBuilder? tablet;
  final ResponsiveWidgetBuilder? desktop;

  @override
  Widget build(BuildContext context) {
    if (TwBreakpoints.isDesktop(context) && desktop != null) return desktop!(context);
    if (TwBreakpoints.isTablet(context) && tablet != null) return tablet!(context);
    return mobile(context);
  }
}
