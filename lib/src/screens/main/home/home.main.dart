import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:invest_cal/src/screens/main/home/home.screen.dart';

class HomeMainScreen extends StatelessWidget {
  const HomeMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: Get.find<SystemController>().getNavigator('home'),
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(
          builder: (context) => HomeScreen(),
          // builder: (context) => StudyScreen(),
          // builder: (context) => TopicScreen(navigatorKey: _navigatorKey),
          // settings: RouteSettings(arguments: {'popGesture': false})
        );
      },
    );
  }
}
