import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/style/text_theme_data.dart';
import 'package:my_habit_tracker/core/theme/widget/checkbox_theme.dart';
import 'package:my_habit_tracker/core/theme/widget/elevated_button_theme.dart';
import 'package:my_habit_tracker/core/theme/widget/floating_action_button_theme.dart';
import 'package:my_habit_tracker/core/theme/widget/icon_button_theme.dart';
import 'package:my_habit_tracker/core/theme/widget/radio_theme.dart';
import 'package:my_habit_tracker/core/theme/widget/text_button_theme.dart';
import 'package:my_habit_tracker/core/theme/widget/text_field_theme.dart';

class MyModeThemeData {
  const MyModeThemeData();

  ThemeData generateLight(BuildContext context) {
    final MyColorTheme color = MyColorTheme.colorOf(context);
    return _generate(context: context, color: color.lightMode);
  }

  ThemeData generateDark(BuildContext context) {
    final MyColorTheme color = MyColorTheme.colorOf(context);
    return _generate(context: context, color: color.darkMode);
  }

  ThemeData _generate({
    required BuildContext context,
    required MyColorThemeData color,
  }) {
    final TextTheme textTheme = Theme.of(
      context,
    ).textTheme.apply(bodyColor: color.font);

    return ThemeData(
      visualDensity: VisualDensity.adaptivePlatformDensity,
      fontFamily: fontFamily,
      textTheme: textTheme,
      colorScheme: color.toColorScheme(),
      unselectedWidgetColor: color.surface,
      primaryColor: color.primary,
      scaffoldBackgroundColor: color.background,
      hintColor: color.hint,
      disabledColor: color.disabled,
      focusColor: color.focused,
      hoverColor: color.focused,
      canvasColor: color.white,
      dividerTheme: DividerThemeData(color: color.divider),
      textSelectionTheme: TextSelectionThemeData(cursorColor: color.primary),
      iconTheme: IconThemeData(color: color.greyLight),
      radioTheme: MyRadioTheme.defaultTheme(context),
      checkboxTheme: MyCheckboxTheme.defaultTheme(context),
      inputDecorationTheme: MyTextFieldTheme.defaultTheme(context),
      textButtonTheme: TextButtonThemeData(
        style: MyTextButtonTheme.primary(context),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: MyElevatedButtonTheme.primary(context),
      ),
      floatingActionButtonTheme: MyFloatingActionButtonTheme.defaultTheme(
        context,
      ),
      iconButtonTheme: IconButtonThemeData(
        style: MyIconButtonTheme.primary(context),
      ),
      dialogTheme: DialogThemeData(backgroundColor: color.white),
    );
  }
}
