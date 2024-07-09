import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoring_system/notifiers/sheet_notifier.dart';
import 'package:tutoring_system/views/auth/widgets/bottom_sheet_view.dart';
import 'package:tutoring_system/views/auth/widgets/custom_colorful_button.dart';
import 'package:tutoring_system/views/auth/widgets/custom_text_button.dart';
import 'package:tutoring_system/views/auth/widgets/custom_text_field.dart';

class PhoneMethodScreen extends StatelessWidget {
  const PhoneMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sheet = Provider.of<SheetNotifier>(context);
    return BottomSheetView(
      title: "Enter your Phone",
      subTitle: "Please enter a phone Number to request a password reset.",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTextField(icon: 'assets/icons/phone.svg',hintText: '+201264532684',),
          CustomTextButton(onPressed: (){
            sheet.setPage(1);
          }, title: "Use another method"),
          Padding(
            padding: const EdgeInsets.only(top: 41),
            child: CustomColorfulButton(
                onPressed: (){
                  sheet.setPage(2);
                },
                text: "Send Link"),
          ),
        ],
      ),
    );
  }
}
