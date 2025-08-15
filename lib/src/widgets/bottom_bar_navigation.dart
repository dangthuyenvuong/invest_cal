import 'package:core/core.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
// import 'package:english_mobile/src/constants/data.dart';
// import 'package:english_mobile/src/controllers/word.controller.dart';
// import 'package:english_mobile/src/core/widgets/animation/bounce_effect.dart';
// import 'package:english_mobile/src/screens/main/add/add.screen.dart';
// import 'package:english_mobile/src/screens/main/add/add.screen_v1.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:invest_cal/src/constants/icons.dart';

class BottomBarNavigation extends StatefulWidget {
  const BottomBarNavigation({super.key, required this.pageController});
  final PageController pageController;

  @override
  State<BottomBarNavigation> createState() => _BottomBarNavigationState();
}

class _BottomBarNavigationState extends State<BottomBarNavigation> {
  bool isBouncing = true;

  @override
  Widget build(BuildContext context) {
    final background = Theme.of(
      context,
    ).bottomNavigationBarTheme.backgroundColor;
    return SBottomBarNavigation(
      pageController: widget.pageController,
      children: [
        SBottomMenuItem(
          text: tr('Home'),
          // icon: 'assets/images/svg/academic-cap.svg',
          // iconFill: 'assets/images/svg/academic-cap-solid.svg',
          icon: Icon(Icons.home),
          // iconActive: Icon(CupertinoIcons.home, color: Colors.pink),
          // badgeCount: 10,
          id: 'home',
        ),
        SBottomMenuItem(
          id: 'trade',
          text: tr('Trade'),
          // badgeCount: 10,
          icon: SvgPicture.asset(MyIcons.calculator,
            colorFilter: ColorFilter.mode(
              Theme.of(context).colorScheme.onSurface,
              BlendMode.srcIn,
            ),
          ),
        ),
        SBottomMenuItem(
          id: 'news',
          text: tr('News'),
          // badgeCount: 10,
          icon: Icon(Icons.newspaper),
        ),
        // SBottomMenuItem(
        //   alpha: 1,
        //   icon: Showcase(
        //     key: Keys.tutorKey3,
        //     targetBorderRadius: BorderRadius.circular(4),
        //     description: tr("Tap to create a post"),
        //     child: Stack(
        //       children: [
        //         BounceEffect(
        //           enabled: isBouncing,
        //           duration: kThemeAnimationDuration,
        //           child: Container(
        //             width: 45,
        //             height: 28,
        //             decoration: BoxDecoration(
        //               color: Theme.of(context).colorScheme.onSurface,
        //               borderRadius: BorderRadius.circular(4),
        //               gradient: const LinearGradient(
        //                 colors: [
        //                   Colors.red,
        //                   Colors.orange,
        //                   Colors.yellow,
        //                   Colors.green,
        //                   Colors.blue,
        //                   Colors.indigo,
        //                   Colors.purple,
        //                 ],
        //                 begin: Alignment.topLeft,
        //                 end: Alignment.bottomRight,
        //               ),
        //               boxShadow: [
        //                 BoxShadow(
        //                   color: Colors.black.withAlpha(100),
        //                   offset: const Offset(0, 4),
        //                   blurRadius: 12,
        //                 ),
        //               ],
        //             ),
        //             child: Center(
        //               child: Icon(
        //                 Icons.add,
        //                 color: background,
        //                 size: 24,
        //                 fontWeight: FontWeight.bold,
        //               ),
        //               // child: SvgPicture.asset(
        //               //   'assets/images/svg/plus.svg',
        //               //   colorFilter: ColorFilter.mode(
        //               //     Theme.of(context).appBarTheme.backgroundColor ??
        //               //         Theme.of(context).scaffoldBackgroundColor,
        //               //     BlendMode.srcIn,
        //               //   ),
        //               // ),
        //             ),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),
        //   onTap: () {
        //     setState(() {
        //       isBouncing = !isBouncing;
        //     });
        //     Get.to(
        //       () => CreatePostScreen(),
        //       fullscreenDialog: true,
        //       transition: Transition.native,
        //     );
        //   },
        // ),
        SBottomMenuItem(
          text: tr('Market'),
          // icon: 'assets/images/svg/clock-svgrepo-com.svg',
          icon: Icon(CupertinoIcons.chart_bar_alt_fill),
          // badgeCount: 10,
          id: 'market',
        ),
        // SBottomMenuItem(
        //   id: 'profile',
        //   text: tr('Profile'),
        //   icon: Container(
        //     height: 24,
        //     width: 24,
        //     padding: EdgeInsets.all(1),
        //     decoration: BoxDecoration(
        //       borderRadius: BorderRadius.circular(100),
        //       // gradient: LinearGradient(colors: Constant.gradientRed),
        //       color: Theme.of(context).colorScheme.onSurface,
        //     ),
        //     child: Stack(
        //       clipBehavior: Clip.none,
        //       children: [
        //         Container(
        //           clipBehavior: Clip.hardEdge,
        //           decoration: BoxDecoration(
        //             borderRadius: BorderRadius.circular(100),
        //           ),
        //           height: 24,
        //           width: 24,
        //           child: Image.network(
        //             'https://i.pravatar.cc/300',
        //             width: 24,
        //             height: 24,
        //           ),
        //         ),
        //         // Positioned(
        //         //     right: -14,
        //         //     top: -18,
        //         //     child: Image.asset('assets/images/cat-noel.png',
        //         //         height: 35, width: 35)),
        //       ],
        //     ),
        //   ),
        // ),
      ],
    );
  }
}
