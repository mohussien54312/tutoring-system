import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:provider/provider.dart';
import 'package:tutoring_system/constants.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';
import 'package:tutoring_system/notifiers/theme_notifier.dart';
import 'package:tutoring_system/views/auth/widgets/bottom_sheet_view.dart';
import 'package:tutoring_system/views/auth/widgets/custom_bottom_sheet.dart';
import 'package:tutoring_system/views/auth/widgets/custom_bottom_sheet_selector.dart';
import 'package:tutoring_system/views/auth/widgets/custom_colorful_button.dart';
import 'package:tutoring_system/views/auth/widgets/custom_text_field.dart';


class VerifyCodeScreen extends StatelessWidget {
  const VerifyCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeNotifier>(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {},icon: const Icon(Icons.close)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: ListView(
          children: [
            const SizedBox(height: 19),
            Text("Authentication Code", style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                shadows: customTextShadow(const Color(0xFF000000).withOpacity(0.25)
                ),
            ),
      ),
            const SizedBox(height: 8),
            RichText(text: TextSpan(children: [
              TextSpan(text: "Enter 5-digit code we just texted to your phone number", style: Theme.of(context).textTheme.titleSmall),
              TextSpan(text: "+1 8976889043", style: Theme.of(context).textTheme.titleSmall!.copyWith(color: kPrimaryColor)),
            ])),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: OTPTextField(
                length: 6,
                width: MediaQuery.of(context).size.width,
                fieldWidth: 50,
                otpFieldStyle: OtpFieldStyle(
                  borderColor: theme.isDarkMode ? Colors.white : Colors.black
                ),
                style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600, color: theme.isDarkMode ? Colors.white : Colors.black),
                textFieldAlignment: MainAxisAlignment.spaceAround,
                fieldStyle: FieldStyle.box,
                onCompleted: (pin) {
                  print("Completed: " + pin);
                },
              ),
            ),
            Text("Use different phone number", style: Theme.of(context).textTheme.titleSmall!.copyWith(color: kPrimaryColor, fontWeight: FontWeight.bold,
            shadows: customTextShadow(kPrimaryColor.withOpacity(0.25))
      )),
            const SizedBox(height: 29),
            CustomColorfulButton(onPressed: (){},text: 'Verify Account'),
            CustomColorfulButton(onPressed: (){
              customBottomSheet(context);
            },text: 'Resend Code', colorful: false,),

    ],
        ),
      ),
    );
  }

}



