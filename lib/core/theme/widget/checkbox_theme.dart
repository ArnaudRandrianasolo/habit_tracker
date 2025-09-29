import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyCheckboxTheme extends StatelessWidget {
  /// [child] defines widget to wrap.
  final Widget child;

  const MyCheckboxTheme({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        checkboxTheme: defaultTheme(context),
      ),
      child: child,
    );
  }

  static CheckboxThemeData defaultTheme(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();

    return CheckboxThemeData(
      splashRadius: 0.0,
      fillColor: WidgetStateProperty.all(color.surface),
      checkColor: WidgetStateProperty.all(color.secondary),
      side: WidgetStateBorderSide.resolveWith(
        (states) => BorderSide(
          width: 2.0,
          color: color.secondary,
        ),
      ),
      visualDensity: const VisualDensity(
        horizontal: VisualDensity.minimumDensity,
        vertical: VisualDensity.minimumDensity,
      ),
    );
  }
}
