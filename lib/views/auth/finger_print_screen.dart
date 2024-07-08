import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:tutoring_system/notifiers/theme_notifier.dart';
import 'package:tutoring_system/views/auth/widgets/custom_colorful_button.dart';

import '../../constants.dart';

class FingerPrintScreen extends StatelessWidget {
  const FingerPrintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeNotifier>(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(flex: 4,),
              Image.asset(theme.isDarkMode ? 'assets/images/fingerprint (2) 1.png' : 'assets/images/fingerprint 1.png', width: 148,height: 148,),
              const Spacer(flex: 1,),
              Text("Fingerprint",style: Theme.of(context).textTheme.titleLarge!.copyWith(color: theme.isDarkMode ? Colors.white : kPrimaryColor,)),
              const SizedBox(height: 16,),
              SizedBox(
                width: 270,
                child: Text("Please put your finger in fingerprint sensor until complete",style: Theme.of(context).textTheme.titleSmall!.copyWith(color: kGreyTextColor), textAlign: TextAlign.center,),
              ),
              const Spacer(flex: 3,),
              CustomColorfulButton(
                  onPressed: (){

                  },
                  color: kBorderColor,
                  text: "Continue"),
              CustomColorfulButton(
                  onPressed: (){

                  },
                  colorful: false,
                  text: "Not Now"),
              const Spacer(flex: 1,),

            ],
          ),
        ),
      ),
    );
  }
}
