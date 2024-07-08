import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoring_system/notifiers/sheet_notifier.dart';
import 'package:tutoring_system/notifiers/theme_notifier.dart';
import 'package:tutoring_system/views/auth/widgets/bottom_sheet_view.dart';
import 'package:tutoring_system/views/auth/widgets/custom_bottom_sheet_selector.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SheetNotifier>(builder: (context, sheet, _){
      final PageController _pageController = PageController(initialPage: sheet.currentPage);
      final theme = Provider.of<ThemeNotifier>(context);

      return BottomSheetView(
        title: "Forgot password?",
        subTitle: "Please choose a method to request a password reset.",
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: CustomBottomSheetSelector(onTap:(){
                sheet.currentPage = 1;
                _pageController.jumpToPage(1);
              },title: "Your email",icon: theme.isDarkMode ? 'assets/icons/sms_dark.png' : 'assets/icons/mail.png',subTitle: "Enter your email",),
            ),
            CustomBottomSheetSelector(onTap:(){},title: "Phone number",icon:theme.isDarkMode ? 'assets/icons/phone_dark.png' : 'assets/icons/phone.png',subTitle: "Enter your phone number",),
          ],
        ),
      );
    });
  }
}
