import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tutoring_system/constants.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    required this.icon,
    required this.hintText,
    super.key,
  });
  final String icon;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 1, color: kPrimaryColor),
      ),alignment: Alignment.center,
      child: TextField(
        decoration: InputDecoration(
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12.0),
              child: SvgPicture.asset(icon,width: 16,height: 14,),
            ),
            hintText: hintText,
            hintMaxLines: 1,
            hintStyle: Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 14, color: kGreyTextColor),
            border: InputBorder.none
        ),
      ),
    );
  }
}
