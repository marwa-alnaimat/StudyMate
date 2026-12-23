
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF5636C5);
  static const Color backgroundColor = Color(0xFFF7F5FF);
  static const Color cardColor = Colors.white;
  static const Color textColor = Color(0xFF17152F);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      surface: cardColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundColor,
      foregroundColor: textColor,
      elevation: 0,
    ),
  );
}
