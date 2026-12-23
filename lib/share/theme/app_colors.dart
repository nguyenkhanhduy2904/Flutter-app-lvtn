import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Colors the app adds on top of the shadcn color scheme.
///
/// Each one reads well as text or icon on the page background, and as a fill
/// with its `Foreground` color on top (same as `destructive`).
abstract final class AppColors {
  static const Map<String, Color> light = {
    'warning': Color(0xffb45309),
    'warningForeground': Color(0xffffffff),
    'positive': Color(0xff15803d),
    'positiveForeground': Color(0xffffffff),
    'special': Color(0xff7c3aed),
    'specialForeground': Color(0xffffffff),
  };

  static const Map<String, Color> dark = {
    'warning': Color(0xfffbbf24),
    'warningForeground': Color(0xff451a03),
    'positive': Color(0xff4ade80),
    'positiveForeground': Color(0xff052e16),
    'special': Color(0xffa78bfa),
    'specialForeground': Color(0xff2e1065),
  };
}

extension AppColorScheme on ShadColorScheme {
  /// Needs attention, but nothing has failed.
  Color get warning => custom['warning']!;
  Color get warningForeground => custom['warningForeground']!;

  /// Success and healthy states.
  Color get positive => custom['positive']!;
  Color get positiveForeground => custom['positiveForeground']!;

  /// Rare: only for what none of the other theme colors describes.
  Color get special => custom['special']!;
  Color get specialForeground => custom['specialForeground']!;
}
