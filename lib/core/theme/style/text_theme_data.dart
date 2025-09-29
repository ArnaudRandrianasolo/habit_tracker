import 'package:flutter/material.dart';
import 'package:my_habit_tracker/core/theme/utils/color_utils.dart';

const String fontFamily = 'asap-regular';

class MyTextThemeData {
  /// Title H1.
  final TextStyle h1;

  /// Title H2.
  final TextStyle h2;

  /// Title H3.
  final TextStyle h3;

  /// Title H4.
  final TextStyle h4;

  /// Text Paragraph.
  final TextStyle paragraph;

  /// Text secondary.
  final TextStyle secondary;

  /// Text information.
  final TextStyle information;

  /// Text label.
  final TextStyle label;

  /// Text button.
  final TextStyle button;

  /// Text text button.
  final TextStyle textButton;

  /// Text link.
  final TextStyle link;

  /// Text tooltip badge.
  final TextStyle tooltip;

  /// Text error message.
  final TextStyle errorText;

  const MyTextThemeData({
    required this.h1,
    required this.h2,
    required this.h3,
    required this.h4,
    required this.paragraph,
    required this.secondary,
    required this.information,
    required this.label,
    required this.button,
    required this.textButton,
    required this.link,
    required this.tooltip,
    required this.errorText,
  });

  factory MyTextThemeData.defaultTheme() => MyTextThemeData(
    h1: TextStyle(
      fontFamily: fontFamily,
      fontSize: 24.0,
      fontWeight: FontWeight.w700,
    ),
    h2: TextStyle(
      fontFamily: fontFamily,
      fontSize: 24.0,
      fontWeight: FontWeight.w500,
    ),
    h3: TextStyle(
      fontFamily: fontFamily,
      fontSize: 20.0,
      fontWeight: FontWeight.w500,
    ),
    h4: TextStyle(
      fontFamily: fontFamily,
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
    ),
    paragraph: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16.0,
      fontWeight: FontWeight.w400,
    ),
    secondary: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
    ),
    information: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      fontStyle: FontStyle.italic,
    ),
    label: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
    ),
    button: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16.0,
      fontWeight: FontWeight.w700,
    ),
    textButton: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
    ),
    link: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14.0,
      fontWeight: FontWeight.w600,
    ),
    tooltip: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16.0,
      fontWeight: FontWeight.w600,
    ),
    errorText: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: ColorUtils.red,
    ),
  );
}
