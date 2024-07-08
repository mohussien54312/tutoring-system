import 'package:flutter/material.dart';
import 'package:tutoring_system/constants.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    required this.title,
    required this.onPressed,
    super.key,
  });
  final String title;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: TextButton(onPressed: onPressed,
        child: Text(title,style: Theme.of(context).textTheme.titleMedium!.copyWith(color: kPrimaryColor)),
      ),
    );
  }
}
