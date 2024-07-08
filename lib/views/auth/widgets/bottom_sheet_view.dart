import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoring_system/constants.dart';
import 'package:tutoring_system/notifiers/theme_notifier.dart';

class BottomSheetView extends StatelessWidget {
  const BottomSheetView({required this.title,required this.subTitle,required this.child,super.key});

  final Widget child;
  final String title;
  final String subTitle;

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeNotifier>(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: (){Navigator.pop(context);},
          child: Container(
              width: 24,
              height: 24,
              margin: const EdgeInsets.only(top: 22),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,color:theme.isDarkMode ? kGreyBorderDark : kGreyBoxColor
              ),
              child: const Icon(Icons.close,size: 16, color: kLightIconColor,)),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0, top: 18),
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        Container(
          width: 230,
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(subTitle, style: Theme.of(context).textTheme.titleSmall!.copyWith(color: kGreyTextColor)),
        ),
        child,
      ],
    );
  }
}
