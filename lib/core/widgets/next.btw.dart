import 'dart:ui';

import 'package:anu_app/core/constants/color.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class NextButton extends StatelessWidget {
  final double? width;
  final double? height;
  final VoidCallback onTap;
  final String title;
  final Color? color;
  final Color? textColor;
  final bool? border;
  final Color? borderColor;

  const NextButton({
    super.key,
    required this.onTap,
    this.width,
    this.borderColor,
    this.height,
    this.border = false,
    this.title = "Next",
    this.color,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6.r),
      child: Container(
        width: width ?? 80.w,
        height: height ?? 42.h,
        padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 7.h),
        decoration: BoxDecoration(
          border: border != false
              ? Border.all(color: borderColor!)
              : Border.all(color: Colors.transparent),
          color: color ?? AppColors.redBlood,
          borderRadius: BorderRadius.circular(6.r),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            color: textColor ?? Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
