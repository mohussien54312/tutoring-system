import 'package:flutter/material.dart';
import 'package:tutoring_system/utils/themes/dark_theme.dart';
import 'package:tutoring_system/utils/themes/light_theme.dart';
import 'package:tutoring_system/views/auth/forgot_password/email_method_screen.dart';
import 'package:tutoring_system/views/auth/forgot_password/forgot_password_screen.dart';
import 'package:tutoring_system/views/auth/forgot_password/phone_method_screen.dart';

class SheetNotifier extends ChangeNotifier{
  int _currentPage = 0;

  int get currentPage => _currentPage;

  List<Widget> pages = const [
    ForgotPasswordScreen(),
    EmailMethodScreen(),
    PhoneMethodScreen(),
  ];

  set currentPage(nextPage) {
    _currentPage = nextPage;
    notifyListeners();
  }

  void nextPage() {
    _currentPage++;
    notifyListeners();
  }

  void previousPage() {
    _currentPage--;
    notifyListeners();
  }

  void setPage(int page) {
    _currentPage = page;
    notifyListeners();
  }


}