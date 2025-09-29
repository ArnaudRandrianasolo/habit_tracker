import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';

class MyColorTheme extends InheritedWidget {
  /// [lightMode] defines lightMode when Brightness is light.
  final MyColorThemeData lightMode;

  /// [darkMode] defines darkMode when Brightness is dark.
  final MyColorThemeData darkMode;

  const MyColorTheme({
    super.key,
    required super.child,
    required this.lightMode,
    required this.darkMode,
  });

  static MyColorTheme colorOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<MyColorTheme>()!;
  }

  static MyColorThemeData of(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;
    final MyColorTheme value = context.dependOnInheritedWidgetOfExactType<MyColorTheme>()!;

    return brightness == Brightness.light ? value.lightMode : value.darkMode;
  }

  @override
  bool updateShouldNotify(MyColorTheme oldWidget) {
    return lightMode != oldWidget.lightMode || darkMode != oldWidget.darkMode;
  }
}
