import 'package:anu_app/core/services/shared.pref.dart';
import 'package:anu_app/routes/app.page.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart'
    show GetMaterialApp;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefService.init();

  runApp(MyApp());
  // runApp(
  //   DevicePreview(
  //     enabled: true,
  //     tools: const [...DevicePreview.defaultTools],
  //     builder: (context) => const MyApp(),
  //   ),
  // );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,

          useInheritedMediaQuery: true,
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,

          title: "ANU",
          theme: ThemeData(
            primarySwatch: Colors.green,
            scaffoldBackgroundColor: Colors.white,
          ),
          initialRoute: AppPages.initial,
          getPages: AppPages.routes,
        );
      },
    );
  }
}

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await PrefService.init();5

//   runApp(
//     DevicePreview(
//       enabled: true,
//       tools: const [...DevicePreview.defaultTools],
//       builder: (context) => const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: Size(375, 812),
//       minTextAdapt: true,
//       builder: (context, child) {
//         return GetMaterialApp(
//           useInheritedMediaQuery: true,
//           builder: (context, child) {
//             return Overlay(
//               initialEntries: [OverlayEntry(builder: (context) => child!)],
//             );
//           },
//           debugShowCheckedModeBanner: false,
//           title: "DIGI",
//           theme: ThemeData(
//             primarySwatch: Colors.green,
//             scaffoldBackgroundColor: Colors.white,
//           ),
//           initialRoute: AppPages.initial,
//           getPages: AppPages.routes,
//         );
//       },
//     );
//   }
// }
