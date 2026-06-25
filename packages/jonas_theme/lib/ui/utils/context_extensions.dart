import 'package:flutter/material.dart';
import '../extensions/tw_color_extension.dart';
import '../extensions/tw_radius_extension.dart';
import '../extensions/tw_shadow_extension.dart';
import '../extensions/tw_spacing_extension.dart';
import '../extensions/tw_text_extension.dart';

extension WakelineContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  TwColorExtension get colors => theme.extension<TwColorExtension>()!;
  TwSpacingExtension get spacing => theme.extension<TwSpacingExtension>()!;
  TwRadiusExtension get radius => theme.extension<TwRadiusExtension>()!;
  TwTextExtension get text => theme.extension<TwTextExtension>()!;
  TwShadowExtension get shadows => theme.extension<TwShadowExtension>()!;
  bool get isDark => theme.brightness == Brightness.dark;
}
