import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    scaffoldBackgroundColor: Color(0xFFEAF7F7),

    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFF4EC9C3),
      primary: Color(0xFF4EC9C3),
      secondary: Color(0xFFFF6B35)
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFFEAF7F7),
      elevation: 0,
      centerTitle: false,
      foregroundColor: Colors.black,
    ),

    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20)
      )
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      hintStyle: TextStyle(color: Colors.grey),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF4EC9C3),
        foregroundColor: Colors.white,
        minimumSize: Size(double.infinity, 55),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(15)
        ),
      ),
    ),

    textTheme: TextTheme(
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.black
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: Colors.black87
      ),
    ),

  );
}