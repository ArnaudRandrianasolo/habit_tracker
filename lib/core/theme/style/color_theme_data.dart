import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/utils/color_utils.dart';

class MyColorThemeData {
  /// All colors.
  final Color primary;
  final Color secondary;
  final Color tertiary;
  final Color info;
  final Color success;
  final Color warning;
  final Color error;
  final Color divider;
  final Color font;
  final Color hint;
  final Color hovered;
  final Color focused;
  final Color disabled;
  final Color surface;
  final Color background;
  final Color onPrimary;
  final Color onSecondary;
  final Color onTertiary;
  final Color onError;
  final Color onSurface;
  final Color onBackground;
  final Color transparency;
  final Color black;
  final Color white;
  final Color blue;
  final Color greenLight;
  final Color purple;
  final Color purpleMedium;
  final Color purpleLight;
  final Color yellow;
  final Color yellowLight;
  final Color greyDark;
  final Color greyMediumDark;
  final Color greyMedium;
  final Color grey;
  final Color greyLight;
  final Color greyUltraLight;

  /// Brightness mode (Brightness.light or Brightness.dark).
  final Brightness brightness;

  const MyColorThemeData({
    required this.primary,
    required this.secondary,
    required this.tertiary,
    required this.info,
    required this.success,
    required this.warning,
    required this.error,
    required this.divider,
    required this.font,
    required this.hint,
    required this.hovered,
    required this.focused,
    required this.disabled,
    required this.surface,
    required this.background,
    required this.onPrimary,
    required this.onSecondary,
    required this.onTertiary,
    required this.onError,
    required this.onSurface,
    required this.onBackground,
    required this.transparency,
    required this.black,
    required this.white,
    required this.blue,
    required this.greenLight,
    required this.purple,
    required this.purpleMedium,
    required this.purpleLight,
    required this.yellow,
    required this.yellowLight,
    required this.greyDark,
    required this.greyMediumDark,
    required this.greyMedium,
    required this.grey,
    required this.greyLight,
    required this.greyUltraLight,
    required this.brightness,
  });

  ColorScheme toColorScheme() {
    return ColorScheme(
      primary: primary,
      secondary: error,
      surface: surface,
      error: error,
      onPrimary: surface,
      onSecondary: black,
      onSurface: primary,
      onError: error,
      brightness: brightness,
    );
  }

  factory MyColorThemeData.lightMode() => const MyColorThemeData(
        primary: ColorUtils.purple,
        secondary: ColorUtils.purpleMedium,
        tertiary: ColorUtils.yellow,
        info: ColorUtils.blue,
        success: ColorUtils.green,
        warning: ColorUtils.orange,
        error: ColorUtils.red,
        divider: ColorUtils.grey,
        font: ColorUtils.font,
        hint: ColorUtils.greyLight,
        hovered: ColorUtils.greyUltraLight,
        focused: ColorUtils.greyUltraLight,
        disabled: ColorUtils.purpleUltraLight,
        surface: ColorUtils.white,
        background: ColorUtils.background,
        onPrimary: ColorUtils.purple,
        onSecondary: ColorUtils.purpleMedium,
        onTertiary: ColorUtils.yellow,
        onError: ColorUtils.red,
        onSurface: ColorUtils.white,
        onBackground: ColorUtils.background,
        transparency: ColorUtils.transparency,
        black: ColorUtils.black,
        greenLight: ColorUtils.greenLight,
        white: ColorUtils.white,
        blue: ColorUtils.blueDark,
        purple: ColorUtils.purple,
        purpleMedium: ColorUtils.purpleMedium,
        purpleLight: ColorUtils.purpleLight,
        yellow: ColorUtils.yellow,
        yellowLight: ColorUtils.yellowLight,
        greyDark: ColorUtils.greyDark,
        greyMedium: ColorUtils.grey,
        greyMediumDark: ColorUtils.greyMediumDark,
        grey: ColorUtils.greyMedium,
        greyLight: ColorUtils.greyLight,
        greyUltraLight: ColorUtils.greyUltraLight,
        brightness: Brightness.light,
      );

  factory MyColorThemeData.darkMode() => const MyColorThemeData(
        primary: ColorUtils.purple,
        secondary: ColorUtils.purpleMedium,
        tertiary: ColorUtils.yellow,
        info: ColorUtils.blue,
        success: ColorUtils.green,
        warning: ColorUtils.orange,
        error: ColorUtils.red,
        divider: ColorUtils.grey,
        font: ColorUtils.font,
        hint: ColorUtils.greyLight,
        hovered: ColorUtils.greyUltraLight,
        focused: ColorUtils.greyUltraLight,
        disabled: ColorUtils.purpleUltraLight,
        surface: ColorUtils.white,
        background: ColorUtils.background,
        onPrimary: ColorUtils.purple,
        onSecondary: ColorUtils.purpleMedium,
        onTertiary: ColorUtils.yellow,
        onError: ColorUtils.red,
        onSurface: ColorUtils.white,
        onBackground: ColorUtils.background,
        transparency: ColorUtils.transparency,
        black: ColorUtils.black,
        white: ColorUtils.white,
        blue: ColorUtils.blueDark,
        greenLight: ColorUtils.greenLight,
        purple: ColorUtils.purple,
        purpleMedium: ColorUtils.purpleMedium,
        purpleLight: ColorUtils.purpleLight,
        yellow: ColorUtils.yellow,
        yellowLight: ColorUtils.yellowLight,
        greyDark: ColorUtils.greyDark,
        greyMedium: ColorUtils.grey,
        greyMediumDark: ColorUtils.greyMediumDark,
        grey: ColorUtils.greyMedium,
        greyLight: ColorUtils.greyLight,
        greyUltraLight: ColorUtils.greyUltraLight,
        brightness: Brightness.dark,
      );
}
