import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/style/mode_theme.dart';
import 'package:my_habit_tracker/core/theme/style/mode_theme_data.dart';
import 'package:my_habit_tracker/core/theme/style/text_theme.dart';
import 'package:my_habit_tracker/core/theme/style/text_theme_data.dart';


export 'style/color_theme.dart';
export 'style/color_theme_data.dart';
export 'style/mode_theme.dart';
export 'style/mode_theme_data.dart';
export 'style/text_theme.dart';
export 'style/text_theme_data.dart';
export 'utils/color_utils.dart';
export 'utils/theme_utils.dart';
export 'widget/card_theme.dart';
export 'widget/checkbox_theme.dart';
export 'widget/dialog_theme.dart';
export 'widget/dropdown_theme.dart';
export 'widget/elevated_button_theme.dart';
export 'widget/icon_button_theme.dart';
export 'widget/floating_action_button_theme.dart';
export 'widget/input_file_theme.dart';
export 'widget/link_theme.dart';
export 'widget/panel_theme.dart';
export 'widget/radio_theme.dart';
export 'widget/text_button_theme.dart';
export 'widget/text_field_theme.dart';

typedef MyThemeBuilder = Widget Function(
  BuildContext context,
  ThemeData theme,
  ThemeData darkTheme,
);

/// Usage :
/// ```dart
/// AppTheme(
///   builder: ...
/// ),
/// ```
class MyTheme extends StatelessWidget {
  /// [lightMode] defines custom light mode.
  final MyColorThemeData? lightMode;

  /// [darkMode] defines custom dark mode.
  final MyColorThemeData? darkMode;

  /// [data] defines lightMode when Brightness is light.
  final MyModeThemeData? data;

  /// [builder] defines a callback builder.
  final MyThemeBuilder builder;

  const MyTheme({
    super.key,
    required this.builder,
    this.lightMode,
    this.darkMode,
    this.data,
  });

  @override
  Widget build(BuildContext context) {
    final MyModeThemeData themeData = data ?? const MyModeThemeData();

    return MyColorTheme(
      lightMode: lightMode ?? MyColorThemeData.lightMode(),
      darkMode: darkMode ?? MyColorThemeData.darkMode(),
      child: MyTextTheme(
        data: MyTextThemeData.defaultTheme(),
        child: MyModeTheme(
          data: themeData,
          child: Builder(
            builder: (context) => builder(
              context,
              themeData.generateLight(context),
              themeData.generateDark(context),
            ),
          ),
        ),
      ),
    );
  }
}
