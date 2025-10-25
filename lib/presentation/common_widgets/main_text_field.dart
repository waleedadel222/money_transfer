import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:money_transfer/utils/app_colors.dart';

class MainTextField extends StatelessWidget {
  final String hintText;
  final double? width;
  final double? height;

  final TextEditingController? controller;
  final FormFieldValidator? validator;

  final double? fontSize;
  final FontWeight? fontWeight;

  final Widget? suffixIcon;
  final TextInputType? textInputType;
  final bool? isObscureText;

  const MainTextField({
    super.key,
    required this.hintText,
    this.width,
    this.height,
    this.controller,
    this.validator,
    this.fontSize,
    this.fontWeight,
    this.suffixIcon,
    this.textInputType,
    this.isObscureText,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // width: double.infinity,
      // height: height ?? 80.h,
      child: TextFormField(
        keyboardType: textInputType,
        controller: controller,
        validator: validator,
        autofocus: false,
        cursorColor: AppColors.primaryColor,
        obscureText: isObscureText ?? false,

        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 18.w,
            vertical: 18.h,
          ),

          hintText: hintText,
          hintStyle: TextStyle(
            color: AppColors.primaryColor,
            fontSize: fontSize ?? 14.sp,
            fontWeight: fontWeight ?? FontWeight.w400,
          ),

          labelText: hintText,
          labelStyle: TextStyle(
            color: AppColors.primaryColor,
            fontSize: fontSize ?? 14.sp,
            fontWeight: fontWeight ?? FontWeight.w400,
          ),

          filled: true,
          fillColor: AppColors.wightColor,

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.primaryColor, width: 1.w),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.primaryColor, width: 1.w),
          ),

          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.redColor, width: 1.w),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: AppColors.redColor, width: 1.w),
          ),
        ),
      ),
    );
  }
}
