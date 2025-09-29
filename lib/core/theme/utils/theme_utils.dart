import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/style/text_theme.dart';
import 'package:my_habit_tracker/core/theme/style/text_theme_data.dart';

extension MyTextStyle on TextStyle {
  TextStyle setColor(Color? color) => copyWith(color: color);
}

extension MyButtonStyle on ButtonStyle {
  ButtonStyle setShape(OutlinedBorder shape) => copyWith(shape: WidgetStateProperty.all(shape));
}

extension MyBuildContext on BuildContext {
  MyColorThemeData getColorThemeData() => dependOnInheritedWidgetOfExactType<MyColorTheme>()?.lightMode ?? dependOnInheritedWidgetOfExactType<MyColorTheme>()!.darkMode;

  MyTextThemeData getTextThemeData() => dependOnInheritedWidgetOfExactType<MyTextTheme>()!.data;
}
