import 'package:flutter/material.dart';
import 'package:tutoring_system/constants.dart';

ThemeData get lightTheme {
  return ThemeData(
      scaffoldBackgroundColor: kBackgroundColor,
      primaryColor: kPrimaryColor,
      brightness: Brightness.light,
      textTheme: const TextTheme(
        titleLarge: TextStyle(
            color: Colors.black,
            fontSize: 22,fontWeight:FontWeight.w600,
          fontFamily: 'Inter'
        ),
        headlineSmall: TextStyle(
            color: Colors.black,
            fontSize: 28,fontWeight:FontWeight.w600,
            fontFamily: 'Inter'
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: kPrimaryColor,
          shape:  CircleBorder(),
          iconSize: 20
      ),
  );
}