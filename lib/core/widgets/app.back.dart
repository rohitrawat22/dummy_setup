import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

/// Reusable back button widget
class AppBackButton extends StatelessWidget {
  final Color? backgroundColor;
  final Color? iconColor;
  final double? size;
  final double? iconSize;
  final VoidCallback? onTap; // Optional custom action

  const AppBackButton({
    super.key,
    this.backgroundColor,
    this.iconColor,
    this.size,
    this.iconSize,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(30.r),
        onTap: onTap ?? () => Get.back(), // 👈 Default = Go back
        child: Ink(
          width: size ?? 50.w,
          height: size ?? 50.w,
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.white,
            borderRadius: BorderRadius.circular(30.r),
          ),
          child: Center(
            child: Icon(
              Icons.arrow_back_ios_new,
              size: iconSize ?? 20.sp,
              color: iconColor ?? Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
