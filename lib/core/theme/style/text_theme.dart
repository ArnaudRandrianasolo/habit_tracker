import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_habit_tracker/core/theme/style/text_theme_data.dart';

class MyTextTheme extends InheritedWidget {
  /// [data] defines data for all textes.
  final MyTextThemeData data;

  const MyTextTheme({
    super.key,
    required super.child,
    required this.data,
  });

  @override
  bool updateShouldNotify(MyTextTheme oldWidget) {
    return oldWidget.data != data;
  }

  static MyTextThemeData of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<MyTextTheme>()!.data;
  }
}
