import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutoring_system/notifiers/sheet_notifier.dart';

void customBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      final pageManager = Provider.of<SheetNotifier>(context);

      return ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: Container(
          width: double.infinity,
          height: 423,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: BoxDecoration(
            // color: Colors.white,
            borderRadius: BorderRadius.circular(23),
          ),
          child: pageManager.pages[pageManager.currentPage],
        ),

      );
    },
  );
}
