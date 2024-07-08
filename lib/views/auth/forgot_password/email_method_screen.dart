import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoring_system/constants.dart';
import 'package:tutoring_system/notifiers/sheet_notifier.dart';
import 'package:tutoring_system/views/auth/widgets/bottom_sheet_view.dart';
import 'package:tutoring_system/views/auth/widgets/custom_colorful_button.dart';
import 'package:tutoring_system/views/auth/widgets/custom_text_button.dart';
import 'package:tutoring_system/views/auth/widgets/custom_text_field.dart';

class EmailMethodScreen extends StatelessWidget {
  const EmailMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sheet = Provider.of<SheetNotifier>(context);
    return BottomSheetView(
        title: "Enter your email",
        subTitle: "Please enter a email address to request a password reset.",
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomTextField(
              icon: 'assets/icons/sms.svg',
              hintText: 'user@example.com',
            ),

            CustomTextButton(onPressed: (){
              sheet.setPage(2);
            }, title: "Use another method"),
            Padding(
              padding: const EdgeInsets.only(top: 41),
              child: CustomColorfulButton(
                  onPressed: (){},
                  text: "Send Link"),
            ),
        ],
      ),
    );
  }
}

