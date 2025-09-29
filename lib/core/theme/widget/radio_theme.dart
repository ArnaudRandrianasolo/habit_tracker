import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/style/color_theme_data.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyRadioTheme extends StatelessWidget {
  /// [child] defines widget to wrap.
  final Widget child;

  const MyRadioTheme({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        radioTheme: defaultTheme(context),
      ),
      child: child,
    );
  }

  static RadioThemeData defaultTheme(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();

    return RadioThemeData(
      splashRadius: 0.0,
      fillColor: WidgetStateProperty.resolveWith((states) => color.secondary),
      visualDensity: const VisualDensity(
        horizontal: VisualDensity.minimumDensity,
        vertical: VisualDensity.minimumDensity,
      ),
    );
  }
}
