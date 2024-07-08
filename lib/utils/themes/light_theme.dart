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
            fontSize: 24,fontWeight:FontWeight.bold,
          fontFamily: 'Inter'
        ),
        titleSmall: TextStyle(
            color: kGreyTextColor,
            fontSize: 16,fontWeight:FontWeight.normal,
          fontFamily: 'Inter'
        ),
        titleMedium: TextStyle(
            color: kGreyTextColor,
            fontSize: 18,fontWeight:FontWeight.w600,
          fontFamily: 'Inter'
        ),
        headlineSmall: TextStyle(
            color: kActiveColor,
            fontSize: 28,fontWeight:FontWeight.bold,
            fontFamily: 'Inter'
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(
          color: Colors.black,size: 20
        )
      ),
      bottomSheetTheme: BottomSheetThemeData(
        modalBarrierColor: kBottomSheetBarrierColor.withOpacity(0.7),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: kPrimaryColor,
          shape:  CircleBorder(),
          iconSize: 20
      ),
  );
}