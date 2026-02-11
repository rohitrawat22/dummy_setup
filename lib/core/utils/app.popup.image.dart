import 'package:anu_app/core/widgets/cached.network.service.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppImagePopup extends StatelessWidget {
  final String imageUrl;

  const AppImagePopup({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      contentPadding: .all(8.r),
      insetPadding: EdgeInsets.all(100),
      content: AppCachedImage(
        borderRadius: .circular(4.r),
        imageUrl: imageUrl,
        fit: BoxFit.contain,
      ),
    );
  }
}
