import 'package:core/core.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:invest_cal/src/screens/main/calendar.screen.dart';
import 'package:invest_cal/src/screens/main/chat.screen.dart';
import 'package:invest_cal/src/screens/main/feature/feature.dart';
import 'package:invest_cal/src/screens/main/feature/feature_main.screen.dart';
import 'package:invest_cal/src/screens/main/home/home.main.dart';
import 'package:invest_cal/src/screens/main/home/home.screen.dart';
import 'package:invest_cal/src/screens/main/notification.screen.dart';
import 'package:invest_cal/src/screens/main/profile/profile_main.screen.dart';
import 'package:invest_cal/src/widgets/bottom_bar_navigation.dart';
import 'package:showcaseview/showcaseview.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  static const routeName = '/main';

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final PageController pageController = PageController(
    // keepPage: true
  );
  // final _screenshotKey = GlobalKey();
  final reportController = Get.find<ReportController>();
  int currentIndex = 0;
  bool isShowReview = false;
  bool isBouncing = true;

  @override
  void initState() {
    super.initState();
    Get.find<SystemController>().initNavigatorKey(4);
  }

  @override
  Widget build(BuildContext context) {
    final enabledCaptureScreen = reportController.enabledCaptureScreen;
    return ShowCaseWidget(
      builder: (context) => Scaffold(
        bottomNavigationBar: BottomBarNavigation(
          pageController: pageController,
        ),
        resizeToAvoidBottomInset: true,

        // appBar: PreferredSize(
        //   preferredSize: Size.fromHeight(56),
        //   child: appBar.AppBar(),
        // ),
        // backgroundColor: Colors.transparent,
        body: SafeArea(
          child: PageView(
            controller: pageController,
            physics: NeverScrollableScrollPhysics(),
            children: [
              HomeMainScreen(),
              FeatureMainScreen(),
              NotificationScreen(),
              // ChatScreen(),
              ProfileMainScreen(),
            ],
            // onPageChanged: (index) {
            //   if (currentIndex != index) {
            //     currentIndex = index;
            //   } else {
            //     Get.find<SystemController>()
            //         .getNavigatorKey(index)
            //         .currentState
            //         ?.popUntil((route) => route.isFirst);
            //   }
            // },
          ),
        ),
      ),
    );
  }
}
