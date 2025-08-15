import 'package:invest_cal/src/screens/auth/login.screen.dart';
import 'package:invest_cal/src/screens/main/main.screen.dart';
import 'package:invest_cal/src/screens/splash.screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static final routes = [
    GetPage(
      name: SplashScreen.routeName,
      page: () => SplashScreen(),
      // middlewares: [AuthMiddleware()]
    ),
    GetPage(
      name: LoginScreen.routeName,
      page: () => LoginScreen(),
      // middlewares: [AuthMiddleware()]
    ),

    GetPage(
      name: MainScreen.routeName,
      page: () => MainScreen(),
      // middlewares: [AuthMiddleware()]
    ),
    // GetPage(
    //   name: SplashScreen.routerName,
    //   page: () => SplashScreen(),
    //   // middlewares: [AuthMiddleware()]
    // ),
  ];
}
