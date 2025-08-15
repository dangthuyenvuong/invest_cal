import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:invest_cal/src/screens/main/feature/feature.dart';
import 'package:invest_cal/src/screens/main/home/home.screen.dart';

class FeatureMainScreen extends StatelessWidget {
  const FeatureMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: Get.find<SystemController>().getNavigator('calculator'),
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(
          builder: (context) => FeatureScreen(),
          // builder: (context) => StudyScreen(),
          // builder: (context) => TopicScreen(navigatorKey: _navigatorKey),
          // settings: RouteSettings(arguments: {'popGesture': false})
        );
      },
    );
  }
}
