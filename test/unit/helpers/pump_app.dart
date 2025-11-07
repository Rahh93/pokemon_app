import 'package:flutter/material.dart';

Widget pumpApp(Widget child) {
  return MaterialApp(
    theme: ThemeData(useMaterial3: true),
    home: child,
  );
}
