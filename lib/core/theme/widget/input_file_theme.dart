import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyInputFileTheme {
  static BoxDecoration defaultTheme(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();

    return BoxDecoration(
      borderRadius: const BorderRadius.all(
        Radius.circular(8.0),
      ),
      color: color.yellowLight,
      border: Border.fromBorderSide(
        BorderSide(
          color: color.yellowLight,
          style: BorderStyle.solid,
          width: 4.0,
        ),
      ),
      boxShadow: <BoxShadow>[
        BoxShadow(
          color: color.yellow,
          offset: const Offset(5, 5),
          blurRadius: 0.0,
          spreadRadius: 0.0,
        ),
      ],
    );
  }

  static BoxDecoration disabledTheme(BuildContext context) {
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
      boxShadow: <BoxShadow>[
        BoxShadow(
          color: color.greyMedium,
          offset: const Offset(5, 5),
          blurRadius: 0.0,
          spreadRadius: 0.0,
        ),
      ],
    );
  }
}
