import 'package:flutter/material.dart';

abstract final class TwShadows {
  static const none = <BoxShadow>[];

  static const sm = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const md = [
    BoxShadow(
      color: Color(0x1F000000),
      blurRadius: 18,
      offset: Offset(0, 8),
    ),
  ];

  static const lg = [
    BoxShadow(
      color: Color(0x26000000),
      blurRadius: 32,
      offset: Offset(0, 18),
    ),
  ];

  static const glow = [
    BoxShadow(
      color: Color(0x3384CC16),
      blurRadius: 36,
      spreadRadius: -8,
    ),
  ];
}
