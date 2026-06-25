import 'package:flutter/widgets.dart';

abstract final class TwBreakpoints {
  static const double sm = 640;
  static const double md = 768;
  static const double lg = 1024;
  static const double xl = 1280;
  static const double x2l = 1536;

  static bool isMobile(BuildContext context) => MediaQuery.sizeOf(context).width < sm;
  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= sm && w < lg;
  }
  static bool isDesktop(BuildContext context) => MediaQuery.sizeOf(context).width >= lg;
}
