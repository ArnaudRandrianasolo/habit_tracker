import 'package:flutter/material.dart';

import 'core/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: MyTheme(
        builder: (BuildContext context, ThemeData theme, ThemeData darkTheme) {
          return Scaffold(body: Center(child: Text('test')));
        },
      ),
    );
  }
}
