import 'package:anu_app/core/constants/color.dart';
import 'package:anu_app/core/widgets/app.btw.dart';
import 'package:anu_app/core/widgets/app.text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class AppError extends StatelessWidget {
  final errorMsg;
  final VoidCallback onRetry;
  AppError({super.key, required this.onRetry, required this.errorMsg});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          AppText(
            title: errorMsg,
            color: AppColors.redBlood,
            fontSize: 20.sp,

            fontWeight: .w800,
          ),
          Gap(10.h),
          AppButton(
            width: 100.w,
            height: 30.h,
            onPressed: () async {
              onRetry();
            },
            title: "Retry",
            color: AppColors.blueMessageImage,
          ),
        ],
      ),
    );
  }
}
