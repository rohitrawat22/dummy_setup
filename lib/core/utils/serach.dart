// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/core/widgets/app.text.field.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class AppSearchCard extends StatelessWidget {
//   final TextEditingController controller;
//   final String hintText;
//   final ValueChanged<String>? onChanged;
//   final VoidCallback? onSearchTap;
//   final Widget? prefixIcon;
//   final double? height;
//   final double? borderRadius;

//   const AppSearchCard({
//     super.key,
//     required this.controller,
//     this.hintText = "Search",
//     this.onChanged,
//     this.onSearchTap,
//     this.prefixIcon,
//     this.height,
//     this.borderRadius,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 12.w),
//       height: height ?? 35.h,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(borderRadius ?? 15.r),
//         boxShadow: const [
//           BoxShadow(
//             offset: Offset(0, 1),
//             blurRadius: 3,
//             spreadRadius: 1,
//             color: Color(0x26000000),
//           ),
//           BoxShadow(
//             offset: Offset(0, 1),
//             blurRadius: 2,
//             spreadRadius: 0,
//             color: Color(0x4D000000),
//           ),
//         ],
//       ),
//       child: AppTextField(
//         controller: controller,
//         hintText: hintText,
//         keyBoardType: TextInputType.text,
//         hintStyle: TextStyle(
//           fontSize: 12.sp,
//           fontWeight: FontWeight.w600,
//           color: const Color(0xFF8B8B8B),
//         ),
//         onChanged: onChanged,
//         prefixIcon: InkWell(
//           onTap: onSearchTap,
//           child:
//               prefixIcon ??
//               Icon(Icons.search, size: 30.r, color: const Color(0xFF8B8B8B)),
//         ),
//         borderRadius: borderRadius ?? 15.r,
//       ),
//     );
//   }
// }
