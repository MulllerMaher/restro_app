import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:restro_app/core/theming/colors.dart';
import 'package:restro_app/core/theming/font_weight_helper.dart';

abstract class TextStyles {
  static TextStyle rubik26W500Medium = GoogleFonts.rubik(
    fontSize: 26,
    fontWeight: FontWeightHelper.medium,
    color: AppColors.blackText,
  );
  static TextStyle rubik16W400Regular = GoogleFonts.rubik(
    fontSize: 16,
    fontWeight: FontWeightHelper.regular,
    color: AppColors.blackText,
  );
    static TextStyle rubik11W400Regular = GoogleFonts.rubik(
    fontSize: 11.sp,
    fontWeight: FontWeightHelper.regular,
    color: AppColors.blackText,
  );
  static TextStyle rubik16W500Regular = GoogleFonts.rubik(
    fontSize: 16,
    fontWeight: FontWeightHelper.regular,
    color: AppColors.primaryColor,
  );
  static TextStyle rubik16W300light = GoogleFonts.rubik(
    fontSize: 16,
    fontWeight: FontWeightHelper.light,
    color: AppColors.lightGrey,
  );
  static TextStyle rubik13W500Medium = GoogleFonts.rubik(
    fontSize: 13,
    fontWeight: FontWeightHelper.medium,
    color: AppColors.primaryColor,
  );
  static TextStyle rubik14W400RegularOrange = GoogleFonts.rubik(
    fontSize: 14,
    fontWeight: FontWeightHelper.regular,
    color: AppColors.primaryColor,
  );
  static TextStyle rubik14W400RegularBlack = GoogleFonts.rubik(
    fontSize: 14,
    fontWeight: FontWeightHelper.regular,
    color: Colors.black,
  );
  static TextStyle Lato12W400RegularGrey = GoogleFonts.lato(
    fontSize: 12,
    fontWeight: FontWeightHelper.regular,
    color: Color(0xff4F4F4F),
  );
}
