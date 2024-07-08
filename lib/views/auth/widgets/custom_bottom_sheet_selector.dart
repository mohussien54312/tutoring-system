import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoring_system/constants.dart';
import 'package:tutoring_system/notifiers/theme_notifier.dart';

class CustomBottomSheetSelector extends StatelessWidget {
  const CustomBottomSheetSelector({
    required this.onTap,
    required this.icon,
    required this.title,
    required this.subTitle,
    super.key,
  });

  final void Function() onTap;
  final String icon;
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeNotifier>(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,alignment: Alignment.center,
        height: 77,
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: theme.isDarkMode ? kGreyBoxDark : kGreyBoxColor,
            border: Border.all(width: 1, color: theme.isDarkMode ? kGreyBorderDark : kGreyColor)
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.only(left: 16, right: 8),
          leading: Image.asset(icon, width: 40,height: 40,),
          title: Text(title, style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Colors.black, fontSize: 14,fontWeight: FontWeight.bold),),
          subtitle: Text(subTitle, style: Theme.of(context).textTheme.titleSmall!.copyWith(color: kSubTextColor, fontSize: 12, fontWeight: FontWeight.w400),),
          trailing: Image.asset('assets/icons/right_arrow.png', width: 40,height: 40,),
        ),
      ),
    );
  }
}
