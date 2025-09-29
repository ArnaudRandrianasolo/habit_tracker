import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyLinkTheme extends StatelessWidget {
  /// [child] defines widget to wrap.
  final Widget child;

  const MyLinkTheme({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return TextButtonTheme(
      data: TextButtonThemeData(style: defaultTheme(context)),
      child: child,
    );
  }

  static ButtonStyle defaultTheme(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();

    return _generate(
      context,
      textColor: color.yellow,
    );
  }

  static ButtonStyle _generate(
    BuildContext context, {
    Color? textColor,
  }) {
    final MyColorThemeData color = context.getColorThemeData();
    final MyTextThemeData text = context.getTextThemeData();

    return TextButton.styleFrom(
      elevation: 0,
      splashFactory: NoSplash.splashFactory,
      foregroundColor: textColor,
      disabledForegroundColor: textColor?.withOpacity(0.5),
      textStyle: text.secondary,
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
          return text.link.copyWith(
            decoration: TextDecoration.underline,
          );
        }
        return text.link;
      }),
    );
  }
}
