import 'package:flutter/material.dart';
import 'package:tutoring_system/utils/themes/dark_theme.dart';
import 'package:tutoring_system/utils/themes/light_theme.dart';

class ThemeNotifier extends ChangeNotifier{
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeData get currentTheme => _isDarkMode ? darkTheme : lightTheme;

  void changeTheme(){
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

}