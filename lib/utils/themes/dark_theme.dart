import 'package:flutter/material.dart';
import 'package:tutoring_system/constants.dart';

ThemeData get darkTheme {
  return ThemeData(
      scaffoldBackgroundColor: Colors.black,
      primaryColor: Colors.white,
      brightness: Brightness.dark,
      textTheme: const TextTheme(
        titleLarge: TextStyle(
            color: Colors.white,
            fontSize: 22,fontWeight:FontWeight.w600,
            fontFamily: 'Inter'
        ),
        headlineSmall: TextStyle(
            color: Colors.white,
            fontSize: 28,fontWeight:FontWeight.w600,
            fontFamily: 'Inter'
        ),
      ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      elevation: 0
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: kPrimaryColor,
      shape:  CircleBorder(),
      iconSize: 20
    )
  );
}