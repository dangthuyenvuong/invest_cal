import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:invest_cal/src/screens/main/profile/profile.screen.dart';

class ProfileMainScreen extends StatefulWidget {
  const ProfileMainScreen({super.key});

  @override
  State<ProfileMainScreen> createState() => _ProfileMainScreenState();
}

class _ProfileMainScreenState extends State<ProfileMainScreen> {
  final GlobalKey<NavigatorState> _navigatorKey = Get.find<SystemController>()
      .getNavigatorKey(3);

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: _navigatorKey,
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(
          builder: (context) => ProfileScreen(navigatorKey: _navigatorKey),
          // builder: (context) => StudyScreen(),
          // builder: (context) => TopicScreen(navigatorKey: _navigatorKey),
          // settings: RouteSettings(arguments: {'popGesture': false})
        );
      },
    );
  }
}
