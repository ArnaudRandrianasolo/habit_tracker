import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyFloatingActionButtonTheme extends StatelessWidget {
  /// [child] defines widget to wrap.
  final Widget child;

  const MyFloatingActionButtonTheme({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        floatingActionButtonTheme: defaultTheme(context),
      ),
      child: child,
    );
  }

  static FloatingActionButtonThemeData defaultTheme(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();

    return FloatingActionButtonThemeData(
      foregroundColor: color.secondary,
      backgroundColor: color.background,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(
          Radius.circular(4.0),
        ),
        side: BorderSide(
          width: 4.0,
          color: color.purpleLight,
        ),
      ),
    );
  }
}
