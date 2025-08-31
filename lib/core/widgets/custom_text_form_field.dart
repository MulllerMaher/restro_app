import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restro_app/core/theming/colors.dart';
import 'package:restro_app/core/theming/styles.dart';

class CustomTextFormField extends StatelessWidget {
  final InputBorder? focusBorder;
  final InputBorder? enabledBorder;
  final TextStyle? inputTextStyle;
  final TextStyle? hintTextStyle;
  final String hintText;
  final bool? isObsecureText;
  final Widget? suffixIcon;
   final Widget? prefixIcon;
  final TextEditingController? controller;
  final Function(String?) validator;

  const CustomTextFormField({
    super.key,

    this.focusBorder,
    this.enabledBorder,
    this.inputTextStyle,
    this.hintTextStyle,
    required this.hintText,
    this.isObsecureText,
    this.suffixIcon,
    this.controller,
    required this.validator,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        return validator(value);
      },
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: hintTextStyle ?? TextStyles.rubik16W300light,
        suffixIcon: suffixIcon,
        prefix: prefixIcon,
        fillColor: AppColors.textFieldColor,
        filled: true,

        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        enabledBorder:
            enabledBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: BorderSide(color: AppColors.textFieldColor, width: 1.3),
            ),
        focusedBorder:
            focusBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0.r),
              borderSide: BorderSide(color: AppColors.textFieldColor, width: 1.3),
            ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0.r),
          borderSide: BorderSide(color: Colors.red, width: 1.3),
        ),
      ),
      style: TextStyles.rubik16W300light,

      obscureText: isObsecureText ?? false,
    );
  }
}
