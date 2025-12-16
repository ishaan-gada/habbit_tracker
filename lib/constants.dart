import 'package:flutter/material.dart';

enum ThemeColors {
  lavender,

  mauve,
  mauve100,
  mauve300,
  mauve500,
  mauve700,
  mauve900,

  neutral1,
  neutral2,
  neutral3,
  neutral4,
  neutral5,
  neutral6,

  black,
  red,
  indigo,
  amber,
  lightgrey,
}

extension ThemeColorExtension on ThemeColors {
  Color get color {
    switch (this) {
      case ThemeColors.lavender:
        return const Color(0xff322275);
      case ThemeColors.indigo:
        return const Color.fromARGB(255, 153, 153, 227);
      case ThemeColors.mauve:
        return const Color(0xFFC9B3F4);
      case ThemeColors.mauve100:
        return const Color(0xFFF7F0FE);
      case ThemeColors.mauve300:
        return const Color(0xFFE3D3FB);
      case ThemeColors.mauve500:
        return const Color(0xFFC9B3F4);
      case ThemeColors.mauve700:
        return const Color(0xFF715AAF);
      case ThemeColors.mauve900:
        return const Color(0xFF322275);

      case ThemeColors.neutral1:
        return const Color(0xFFFFFFFF);
      case ThemeColors.neutral2:
        return const Color(0xFFCACACA);
      case ThemeColors.neutral3:
        return const Color(0xFF989898);
      case ThemeColors.neutral4:
        return const Color(0xFF5B5B5B);
      case ThemeColors.neutral5:
        return const Color(0xFF424242);
      case ThemeColors.neutral6:
        return const Color(0xFF121212);

      case ThemeColors.black:
        return const Color(0xFF051011);

      case ThemeColors.red:
        return const Color.fromARGB(255, 255, 20, 20).withValues(alpha: 0.5);
      case ThemeColors.amber:
        return const Color.fromARGB(255, 229, 167, 10);
      case ThemeColors.lightgrey:
        return const Color(0xffF0F0F0);
      default:
        return Colors.black;
    }
  }
}
