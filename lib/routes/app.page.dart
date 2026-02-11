import 'package:anu_app/features/0splash/splash.dart';
import 'package:anu_app/features/1auth/view/login.dart';
import 'package:anu_app/routes/routes.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppPages {
  static const initial = AppPath.splash;

  static final routes = <GetPage>[
    GetPage(name: AppPath.splash, page: () => SplashScreen()),
    GetPage(name: AppPath.login, page: () => LoginScreen()),
  ];
}
