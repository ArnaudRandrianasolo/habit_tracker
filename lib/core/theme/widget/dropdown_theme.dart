import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/style/text_theme_data.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyDropdownTheme {
  static InputDecoration defaultTheme(BuildContext context) {
    final MyTextThemeData text = context.getTextThemeData();
    final MyColorThemeData color = context.getColorThemeData();

    const BorderRadius radius = BorderRadius.all(Radius.circular(4.0));

    final OutlineInputBorder errorBorder = OutlineInputBorder(
      borderSide: BorderSide(width: 2.0, color: color.error),
      borderRadius: radius,
    );

    final OutlineInputBorder defaultBorder = OutlineInputBorder(
      borderSide: BorderSide(width: 2.0, color: color.secondary),
      borderRadius: radius,
    );

    final OutlineInputBorder focusedBorder = OutlineInputBorder(
      borderSide: BorderSide(width: 2.0, color: color.primary),
      borderRadius: radius,
    );

    return InputDecoration(
      filled: true,
      isDense: true,
      errorMaxLines: 4,
      contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
      prefix: const Padding(
        padding: EdgeInsets.only(left: 12.0),
      ),
      suffixIconConstraints: const BoxConstraints(
        maxHeight: 40.0,
        minWidth: 40.0,
      ),
      errorStyle: text.errorText,
      hintStyle: text.paragraph,
      labelStyle: text.label,
      helperStyle: text.paragraph,
      fillColor: color.white,
      focusColor: color.focused,
      hoverColor: color.hovered,
      border: defaultBorder,
      enabledBorder: defaultBorder,
      focusedBorder: focusedBorder,
      errorBorder: errorBorder,
      focusedErrorBorder: errorBorder,
    );
  }
}
