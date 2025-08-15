import 'package:core/core.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:invest_cal/src/app_routes.dart';
import 'package:invest_cal/src/constants/theme.dart';
import 'package:invest_cal/src/screens/splash.screen.dart';

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final systemController = Get.find<SystemController>();
  // final _navigatorObserver = UnfocusOnPopObserver();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return GetMaterialApp(
        // debugShowMaterialGrid: true,
        scaffoldMessengerKey: systemController.scaffoldMessengerKey,
        navigatorKey: systemController.navigatorKey,
        debugShowCheckedModeBanner: false,
        initialRoute: SplashScreen.routeName,
        getPages: AppRoutes.routes,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        themeMode: systemController.themeMode,
        darkTheme: darkTheme,
        theme: lightTheme,
        // navigatorObservers: [_navigatorObserver],
        builder: (context, child) {
          return Stack(
            children: [
              RepaintBoundary(
                key: Get.find<ReportController>().screenshotKey,
                child: NotificationListener<ScrollNotification>(
                  onNotification: (notification) {
                    if (notification is UserScrollNotification) {
                      FocusScope.of(context).unfocus();
                      FocusManager.instance.primaryFocus?.unfocus();
                    }
                    return true;
                  },
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      FocusScope.of(context).unfocus();
                      FocusManager.instance.primaryFocus?.unfocus();
                      // new TextEditingController().clear();
                    },
                    child: child,
                  ),
                ),
              ),
              Obx(() {
                !systemController.isAppVisible.value;
                return !systemController.isAppVisible.value
                    ? Scaffold(
                        body: Container(
                          height: double.infinity,
                          // width: double.infinity,
                          child: Center(
                            child: Image.asset(
                              'assets/images/logo.png',
                              width: 100,
                              height: 100,
                            ),
                          ),
                        ),
                      )
                    : SizedBox();
              }),
            ],
          );
        },
      );
    });
  }
}

// class UnfocusOnPopObserver extends NavigatorObserver {
//   // @override
//   // void didPush(Route route, Route? previousRoute) {
//   //   super.didPush(route, previousRoute);
//   //   WidgetsBinding.instance.addPostFrameCallback((_) {
//   //     print("didPush");
//   //     FocusManager.instance.primaryFocus?.unfocus();
//   //   });
//   // }

//   @override
//   void didPop(Route route, Route? previousRoute) {
//     super.didPop(route, previousRoute);

//     // Delay 1 frame để đảm bảo context đã ổn định
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       print("didPop");
//       FocusManager.instance.primaryFocus?.unfocus();
//     });
//   }
// }
