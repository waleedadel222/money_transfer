import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:money_transfer/utils/app_colors.dart';


class MainButton extends StatelessWidget {
  final String textOnButton;
  final double? textFontSize;
  final FontWeight? textFontWeight;
  final Function? onButtonTap;
  final double? width;
  final double? height;
  final double? borderRadius;

  const MainButton({
    super.key,
    required this.textOnButton,
    this.textFontSize,
    this.textFontWeight,
    this.onButtonTap,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onButtonTap as Function()?,

      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        // padding: EdgeInsets.symmetric(vertical: 14.h),
        // fixedSize: Size(width ?? 331.w, height ?? 56.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
        ),
      ),
      child: Text(
        textOnButton,
        style: TextStyle(
          color: AppColors.wightColor,
          fontSize: textFontSize ?? 18.sp,
          fontWeight: textFontWeight ?? FontWeight.w600,
        ),
      ),
    );
  }
}
