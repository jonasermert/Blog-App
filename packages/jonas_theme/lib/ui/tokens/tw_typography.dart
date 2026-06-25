import 'package:flutter/material.dart';

abstract final class TwTypography {
  static const fontFamily = 'Inter';

  static const xs = TextStyle(fontSize: 12, height: 1.45, letterSpacing: 0);
  static const sm = TextStyle(fontSize: 14, height: 1.5, letterSpacing: 0);
  static const base = TextStyle(fontSize: 16, height: 1.55, letterSpacing: -0.1);
  static const lg = TextStyle(fontSize: 18, height: 1.55, letterSpacing: -0.2);
  static const xl = TextStyle(fontSize: 20, height: 1.35, letterSpacing: -0.3);
  static const x2l = TextStyle(fontSize: 24, height: 1.25, letterSpacing: -0.5);
  static const x3l = TextStyle(fontSize: 32, height: 1.15, letterSpacing: -0.9);
  static const x4l = TextStyle(fontSize: 42, height: 1.08, letterSpacing: -1.3);
  static const x5l = TextStyle(fontSize: 56, height: 1.02, letterSpacing: -2.0);

  static const fontNormal = FontWeight.w400;
  static const fontMedium = FontWeight.w500;
  static const fontSemibold = FontWeight.w600;
  static const fontBold = FontWeight.w700;
}
