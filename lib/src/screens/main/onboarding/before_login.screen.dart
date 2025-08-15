import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:invest_cal/src/screens/auth/login.screen.dart';
import 'package:shimmer/shimmer.dart';

class BeforeLoginScreen extends StatefulWidget {
  const BeforeLoginScreen({super.key});

  @override
  State<BeforeLoginScreen> createState() => _BeforeLoginScreenState();
}

class _BeforeLoginScreenState extends State<BeforeLoginScreen> {
  final pageController = PageController();
  int currentPage = 0;
  bool isDark = false;

  @override
  void initState() {
    super.initState();

    // Đặt status bar chữ đen
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark, // Android
        statusBarBrightness: Brightness.light, // iOS
      ),
    );
  }

  @override
  void dispose() {
    // Reset lại đúng với theme hiện tại (sáng/tối) của app

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    isDark = Theme.of(context).brightness == Brightness.dark;

    var pages = [
      _PageView(
        image: 'assets/images/people-couple.png',
        title1: 'Connect with',
        title2: 'Your Partner 👫',
        description:
            "Share your love story with your partner, post everything you want to tell your partner.",
      ),
      _PageView(
        image: 'assets/images/people-travel.png',
        title1: 'Discover Perfect',
        title2: 'Destinations 🌎',
        description:
            "Explore the world with your partner, pin your favorite places and share your memories.",
      ),
      _PageView(
        image: 'assets/images/people-travel.png',
        title1: 'Chat with',
        title2: 'Your Partner 💬',
        description:
            "Chat with your partner, and keep your conversations safe.",
      ),
    ];

    return Scaffold(
      body: Stack(
        children: [
          PageView(
            physics: NeverScrollableScrollPhysics(),
            controller: pageController,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            children: pages,
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: Spacing.small,
                children: List.generate(
                  3,
                  (index) => _Dot(
                    isActive: index == currentPage,
                    onTap: () {
                      setState(() {
                        currentPage = index;
                      });
                      pageController.animateToPage(
                        index,
                        duration: kThemeAnimationDuration,
                        curve: Curves.easeInOut,
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SafeArea(
                child: SButton(
                  rounded: true,
                  bgGradient: LinearGradient(colors: Constant.gradientRed),
                  size: SSize.large,

                  onTap: () {
                    if (currentPage == pages.length - 1) {
                      Get.offAll(() => LoginScreen());
                    }
                    pageController.animateToPage(
                      currentPage + 1,
                      duration: kThemeAnimationDuration,
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Shimmer.fromColors(
                    baseColor: Colors.white,
                    highlightColor: Constant.gradientRed[0],
                    period: Duration(seconds: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: Spacing.xSmall,
                      children: [
                        Text(
                          currentPage == pages.length - 1
                              ? "Get Started"
                              : "Continue",
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                        SvgPicture.asset(
                          'assets/images/svg/chevron-double-right.svg',
                          width: 20,
                          height: 20,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PageView extends StatelessWidget {
  const _PageView({
    super.key,
    required this.image,
    required this.title1,
    required this.title2,
    required this.description,
  });
  final String image;
  final String title1;
  final String title2;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        children: [
          Container(color: Color(0xFFfdeac3)),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              child: Container(
                // color: Colors.red,
                alignment: Alignment.center,
                padding: EdgeInsets.only(
                  top: 0,
                  bottom: 200,
                  left: 30,
                  right: 30,
                ),
                // padding: EdgeInsets.symmetric(horizontal: 50),
                // constraints: BoxConstraints(maxWidth: 600),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Expanded(
                //   child: SafeArea(
                //     child: Container(
                //       color: Colors.red,
                //       alignment: Alignment.center,
                //       // padding: EdgeInsets.symmetric(horizontal: 50),
                //       // constraints: BoxConstraints(maxWidth: 600),
                //       child: Image.asset(
                //         'assets/images/people-travel.png',
                //         fit: BoxFit.cover,
                //       ),
                //     ),
                //   ),
                // ),
                Container(
                  padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 100,
                    bottom: 80,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.white,
                        Colors.white,
                        Colors.white.withAlpha(0),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                  child: SafeArea(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FadeInUp(
                          delay: Duration(milliseconds: 100),
                          child: Text(
                            title1,
                            style: TextStyle(
                              height: 1.3,
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        FadeInUp(
                          delay: Duration(milliseconds: 200),
                          child: Text(
                            title2,
                            style: TextStyle(
                              height: 1.3,
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFFf25404),
                            ),
                          ),
                        ),
                        SizedBox(height: Spacing.large),
                        FadeInUp(
                          delay: Duration(milliseconds: 300),
                          child: Text(
                            description,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({super.key, this.isActive = false, required this.onTap});
  final bool isActive;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: kThemeAnimationDuration,
        width: isActive ? 40 : 10,
        height: 10,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

class FadeInUp extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double fromY;

  const FadeInUp({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 300),
    this.fromY = 30.0,
  });

  @override
  State<FadeInUp> createState() => _FadeInUpState();
}

class _FadeInUpState extends State<FadeInUp>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    _offsetAnimation = Tween<Offset>(
      begin: Offset(0, widget.fromY / 100), // ví dụ: 30px => 0.3
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _opacityAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacityAnimation,
      child: SlideTransition(position: _offsetAnimation, child: widget.child),
    );
  }
}
