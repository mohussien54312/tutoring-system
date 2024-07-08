import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoring_system/notifiers/theme_notifier.dart';

import '../../../constants.dart';

class CustomColorfulButton extends StatelessWidget {
  const CustomColorfulButton({
    this.color = kPrimaryColor,
    required this.onPressed,
    required this.text,this.colorful = true,
    super.key,
  });

  final String text;
  final void Function() onPressed;
  final bool colorful;
  final Color color;
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeNotifier>(context);

    return Container(
      width: double.infinity, height: 56,
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: ElevatedButton(onPressed: onPressed,
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(!colorful ? Colors.transparent : color),
            shadowColor: MaterialStateProperty.all(Colors.transparent),
            // overlayColor: MaterialStateProperty.all(Colors.transparent),
            // foregroundColor: MaterialStateProperty.all(Colors.transparent),
            elevation: MaterialStateProperty.all(0),
            side: MaterialStateProperty.all<BorderSide>(!colorful ? const BorderSide(width: 1, color: kBorderColor) : const BorderSide()),

          ),
          child: Text(text, style: Theme.of(context).textTheme.titleMedium!.copyWith(color: !colorful ? theme.isDarkMode ? kLightTextDark : kInactiveColor : Colors.white),
          )),
    );
  }
}
