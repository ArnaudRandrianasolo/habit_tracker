import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/theme.dart';

class MyTextFieldTheme extends StatelessWidget {
  /// [child] defines widget to wrap.
  final Widget child;

  const MyTextFieldTheme({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        inputDecorationTheme: defaultTheme(context),
      ),
      child: child,
    );
  }

  static InputDecorationTheme defaultTheme(BuildContext context) {
    final MyColorThemeData color = context.getColorThemeData();
    final MyTextThemeData text = context.getTextThemeData();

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

    return InputDecorationTheme(
      filled: true,
      isDense: true,
      errorMaxLines: 4,
      fillColor: color.surface,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      errorStyle: text.paragraph.setColor(color.error),
      hintStyle: text.paragraph.setColor(color.hint),
      prefixIconColor: color.hint,
      suffixIconColor: color.hint,
      contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
      border: defaultBorder,
      enabledBorder: defaultBorder,
      focusedBorder: focusedBorder,
      errorBorder: errorBorder,
      focusedErrorBorder: errorBorder,
    );
  }
}
