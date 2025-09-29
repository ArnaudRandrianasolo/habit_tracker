import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyPanelTheme {
  static BoxDecoration defaultTheme(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();

    return BoxDecoration(
      borderRadius: const BorderRadius.all(
        Radius.circular(8.0),
      ),
      color: color.greyLight,
      border: Border.fromBorderSide(
        BorderSide(
          color: color.greyLight,
          style: BorderStyle.solid,
          width: 4.0,
        ),
      ),
    );
  }
}
