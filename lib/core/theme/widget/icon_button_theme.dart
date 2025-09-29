import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyIconButtonTheme extends StatelessWidget {
  /// [child] defines widget to wrap.
  final Widget child;

  const MyIconButtonTheme({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return IconButtonTheme(
      data: IconButtonThemeData(style: primary(context)),
      child: child,
    );
  }

  static ButtonStyle primary(BuildContext context) {
    return _generate(
      context,
    );
  }

  static ButtonStyle filled(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();

    return _generate(
      context,
      textColor: color.surface,
      backgroundColor: color.secondary,
      borderColor: color.secondary,
    );
  }

  static ButtonStyle _generate(
    BuildContext context, {
    Color? textColor,
    Color? backgroundColor,
    Color? borderColor,
  }) {
    final MyColorThemeData color = context.getColorThemeData();

    return IconButton.styleFrom(
      elevation: 0.0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
      ),
      padding: const EdgeInsets.all(4.0),
      iconSize: 32.0,
    ).copyWith(
      mouseCursor: WidgetStateMouseCursor.clickable,
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return color.disabled;
        }
        if (states.contains(WidgetState.focused)) {
          return color.white;
        }
        if (states.contains(WidgetState.hovered)) {
          return color.white;
        }
        return backgroundColor ?? color.transparency;
      }),
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return BorderSide(color: color.disabled, width: 2.0);
        }
        return BorderSide(color: borderColor ?? color.transparency, width: 0.0);
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return color.disabled;
        }
        if (states.contains(WidgetState.focused)) {
          return color.primary;
        }
        if (states.contains(WidgetState.hovered)) {
          return color.primary;
        }
        return textColor ?? color.secondary;
      }),
    );
  }
}
