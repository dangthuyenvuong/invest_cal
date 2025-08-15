import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:invest_cal/src/controllers/app.controller.dart';
import 'package:invest_cal/src/screens/auth/login.screen.dart';
import 'package:invest_cal/src/screens/main/main.screen.dart';
import 'package:invest_cal/src/screens/main/onboarding/before_login.screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const routeName = '/splash';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  @override
  Widget build(BuildContext context) {
    Future.microtask(() {
      Get.offAll(
        () => MainScreen(),
        transition: Transition.fade,
        duration: Duration(milliseconds: 0),
      );

      return;
      final authController = Get.find<AuthController>();
      if (authController.token == null) {
        Get.offAll(
          () => LoginScreen(),
          transition: Transition.fade,
          duration: Duration(milliseconds: 0),
        );
      } else {
        final appController = Get.find<AppController>();
        // if (appController.setting?.course_type.isEmpty ?? true) {
        //   Get.offAll(() => OnboardingScreen(),
        //       transition: Transition.fade, duration: Duration(milliseconds: 0));
        // } else {
        Get.offAll(
          () => MainScreen(),
          transition: Transition.fade,
          duration: Duration(milliseconds: 0),
        );
        // Get.offAll(
        //   () => BeforeLoginScreen(),
        //   transition: Transition.fade,
        //   duration: Duration(milliseconds: 0),
        // );
        // }
        // }
      }

      // final authController = Get.find<AuthController>();
      // final authController = Get.find<AuthController>();

      // if (authController.checkLogin()) {
      //   Future.delayed(Duration(seconds: 2), () {
      //     // fade animation
      //     Get.offAll(() => MainScreen(),
      //         transition: Transition.fade, duration: Duration(milliseconds: 0));
      //   });
      // } else {
      //   Future.delayed(Duration(seconds: 2), () {
      //     Get.offAll(() => AuthMainScreen(),
      //         transition: Transition.fade, duration: Duration(milliseconds: 0));
      //   });
      // }
    });

    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      // color: Colors.white,
      body: Container(
        height: height,
        // width: double.infinity,
        child: Center(
          child: Image.asset('assets/images/logo.png', width: 100, height: 100),
        ),
      ),
    );
  }
}
