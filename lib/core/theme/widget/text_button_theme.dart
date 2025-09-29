import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyTextButtonTheme extends StatelessWidget {
  /// [child] defines widget to wrap.
  final Widget child;

  const MyTextButtonTheme({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return TextButtonTheme(
      data: TextButtonThemeData(style: primary(context)),
      child: child,
    );
  }

  static ButtonStyle primary(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();

    return _generate(
      context,
      textColor: color.primary,
    );
  }

  static ButtonStyle secondary(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();
    final MyTextThemeData text = context.getTextThemeData();

    return _generate(
      context,
      textColor: color.primary,
      textStyle: text.secondary,
    );
  }

  static ButtonStyle tertiary(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();
    final MyTextThemeData text = context.getTextThemeData();

    return _generate(
      context,
      textColor: color.tertiary,
      textStyle: text.secondary,
    );
  }

  static ButtonStyle _generate(
    BuildContext context, {
    Color? textColor,
    TextStyle? textStyle,
  }) {
    final MyColorThemeData color = context.getColorThemeData();
    final MyTextThemeData text = context.getTextThemeData();

    return TextButton.styleFrom(
      elevation: 0,
      splashFactory: NoSplash.splashFactory,
      foregroundColor: textColor,
      disabledForegroundColor: textColor?.withOpacity(0.5),
      textStyle: textStyle ?? text.textButton,
      padding: EdgeInsets.zero,
    ).copyWith(
      mouseCursor: WidgetStateMouseCursor.clickable,
      overlayColor: WidgetStateProperty.resolveWith<Color>(
        (Set<WidgetState> states) {
          return color.transparency;
        },
      ),
      textStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.hovered)) {
          return textStyle?.copyWith(
                decoration: TextDecoration.underline,
              ) ??
              text.textButton.copyWith(
                decoration: TextDecoration.underline,
              );
        }
        return textStyle ?? text.textButton;
      }),
    );
  }
}
