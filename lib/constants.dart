import 'package:flutter/material.dart';


const Color kPrimaryColor = Color(0xFF1E2857);
const Color kSecondaryColor = Color(0xFFC8D0F6);
const Color kGreyColor = Color(0xFFF9FAFB);
const Color kBackgroundColor = Color(0xFFFFFFFF);

const Color kLightTextColor = Color(0xFFD9D9D9);
const Color kGreyTextColor = Color(0xFF97A9BD);
const Color kSubTextColor = Color(0xFF6B7280);

const Color kInactiveColor = Color(0xFF9CA3AF);
const Color kBlueColor = Color(0xFF0564F1);
const Color kRedColor = Color(0xFFFF445D);

const Color kBorderColor = Color(0xFF6872A1);
const Color kBottomSheetBarrierColor = Color(0xFF2C3658);

const Color kYellowColor = Color(0xFFFDC83D);
const Color kLightRedColor = Color(0xFFFFF5F6);
const Color kActiveColor = Color(0xFF111827);


const Color kGreyBoxColor = Color(0xFFF9FAFB);
const Color kLightIconColor = Color(0xFF9CA3AF);

/// Dark Mode
const Color kLightTextDark = Color(0xFFBBC2E1);
const Color kGreyBoxDark = Color(0xFF1F2937);
const Color kGreyBorderDark = Color(0xFF374151);



List<Shadow>? customTextShadow(Color color) => [Shadow(
  offset: const Offset(0, 4),
  blurRadius: 4,
  color: color,
)];