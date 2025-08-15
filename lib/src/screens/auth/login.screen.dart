import 'package:core/core.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:invest_cal/src/controllers/app.controller.dart';
import 'package:invest_cal/src/screens/main/main.screen.dart';
import 'package:invest_cal/src/screens/main/onboarding/after_login.screen.dart';
import 'package:invest_cal/src/widgets/icon_logo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// class AppleSignInButton extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return SignInWithAppleButton(
//       onPressed: () async {
//         final credential = await SignInWithApple.getAppleIDCredential(
//           scopes: [
//             AppleIDAuthorizationScopes.email,
//             AppleIDAuthorizationScopes.fullName,
//           ],
//         );

//         print('User ID: ${credential.userIdentifier}');
//         print('Email: ${credential.email}');
//         print('Full Name: ${credential.givenName} ${credential.familyName}');
//       },
//     );
//   }
// }

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const String routeName = '/login';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconLogo(size: 48, padding: EdgeInsets.only(bottom: 16)),
              FittedBox(
                child: Text(
                  tr('Login/sign up with'),
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 32),
              Wrap(
                runSpacing: 8,
                children: [
                  // _ButtonLoginWith(
                  //   icon: 'assets/images/svg/fb.svg',
                  //   text: '${tr("Continue with")} Facebook',
                  //   onTap: () async {
                  //     final authController = Get.find<AuthController>();
                  //     final user = await authController
                  //         .fakeLogin('${API_URL}/auth/v1/fake-login');

                  //     // Get.offAll(() => MainScreen(),
                  //     //     transition: Transition.cupertino,
                  //     //     duration: Duration(milliseconds: 1000));

                  //     Get.offAll(() => OnboardingScreen(),
                  //         transition: Transition.cupertino,
                  //         duration: Duration(milliseconds: 1000));

                  //     // final credential = await AuthService.signInWithFacebook();
                  //     // if (credential == null) {
                  //     //   final authController = Get.find<AuthController>();
                  //     //   final user = await authController
                  //     //       .fakeLogin('${API_URL}/auth/v1/fake-login');

                  //     //   Get.offAll(() => MainScreen(),
                  //     //       transition: Transition.cupertino,
                  //     //       duration: Duration(milliseconds: 1000));
                  //     // }
                  //   },
                  // ),
                  _ButtonLoginWith(
                    icon: 'assets/images/svg/google.svg',
                    text: '${tr("Continue with")} Google',
                    onTap: () async {
                      final authController = Get.find<AppController>();
                      final res = await authController.fakeLogin();
                      // if (res.setting.course_type.isEmpty) {
                      //   Get.offAll(() => OnboardingScreen(),
                      //       transition: Transition.cupertino,
                      //       duration: Duration(milliseconds: 1000));
                      //   return;
                      // } else {
                      // Get.offAll(() => MainScreen(),
                      //     transition: Transition.rightToLeft,
                      //     duration: Duration(milliseconds: 200));
                      Get.offAll(
                        () => AfterLoginScreen(),
                        transition: Transition.rightToLeft,
                        duration: Duration(milliseconds: 200),
                      );
                      // }

                      // final credential = await AuthService.signInWithGoogle();
                      // if (credential == null) {
                      //   Get.offAll(() => MainScreen(),
                      //       transition: Transition.rightToLeft,
                      //       duration: Duration(milliseconds: 200));
                      // }
                    },
                  ),
                  if (defaultTargetPlatform == TargetPlatform.iOS)
                    _ButtonLoginWith(
                      onTap: () async {
                        final credential = await AuthService.signInWithApple();

                        print('User ID: ${credential.userIdentifier}');
                        print('Email: ${credential.email}');
                        print(
                          'Full Name: ${credential.givenName} ${credential.familyName}',
                        );
                      },
                      iconWidget: SvgPicture.asset(
                        'assets/images/svg/apple.svg',
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(
                          Theme.of(context).brightness == Brightness.light
                              ? Colors.black
                              : Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                      text: '${tr("Continue with")} Apple',
                    ),
                ],
              ),
              SizedBox(height: 32),
              Text.rich(
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
                TextSpan(
                  children: [
                    TextSpan(text: tr('By continuing, you agree to our ')),
                    TextSpan(
                      text: tr('Terms of Service'),
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: tr(',and you are read our ')),
                    TextSpan(
                      text: tr('Privacy Policy '),
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: tr('of website')),
                  ],
                ),
              ),
              // InkWell(
              //   onTap: () {
              //     Get.find<SystemController>().toggleTheme();
              //   },
              //   child: Text(tr('Toggle Theme')),
              // )
            ],
          ),
        ),
      ),
    );
  }
}

class _ButtonLoginWith extends StatelessWidget {
  const _ButtonLoginWith({
    super.key,
    this.icon,
    required this.text,
    this.iconWidget,
    this.onTap,
  }) : assert(
         icon != null || iconWidget != null,
         'Either icon or iconWidget must be provided',
       );

  final String? icon;
  final String text;
  final Widget? iconWidget;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            onTap?.call();
            // Get.offAll(() => MainScreen(),
            //     transition: Transition.rightToLeft,
            //     duration: Duration(milliseconds: 200));
          },
          child: Container(
            padding: EdgeInsets.all(12),
            child: Row(
              children: [
                iconWidget ?? SvgPicture.asset(icon!, width: 24, height: 24),
                Expanded(
                  child: Text(
                    text,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(width: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
