import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyCardTheme {
  static BoxDecoration defaultTheme(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();

    return BoxDecoration(
      borderRadius: const BorderRadius.all(
        Radius.circular(8.0),
      ),
      color: color.surface,
      border: Border.fromBorderSide(
        BorderSide(
          color: color.primary,
          style: BorderStyle.solid,
          width: 4.0,
        ),
      ),
      boxShadow: <BoxShadow>[
        BoxShadow(
          color: color.secondary,
          offset: const Offset(5, 5),
          blurRadius: 0.0,
          spreadRadius: 0.0,
        ),
      ],
    );
  }
}
