import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/mode_theme_data.dart';

class MyModeTheme extends InheritedWidget {
  /// [child] defines widget to wrap.
  final MyModeThemeData data;

  const MyModeTheme({
    super.key,
    required super.child,
    required this.data,
  });

  static MyModeThemeData of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<MyModeTheme>()!.data;
  }

  @override
  bool updateShouldNotify(covariant MyModeTheme oldWidget) {
    return data != oldWidget.data;
  }
}
