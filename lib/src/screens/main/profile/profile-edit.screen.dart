import 'package:core/core.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:invest_cal/src/widgets/icon_back.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key, this.navigatorKey});
  final GlobalKey<NavigatorState>? navigatorKey;

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  final userController = Get.find<UserController>();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: SAppBar(
          leading: IconBack(navigatorKey: widget.navigatorKey),
          padding: EdgeInsets.only(left: 0, right: 40),
          title: Text(tr("Edit profile"), textAlign: TextAlign.center),
          // actions: [IconSearch()],
        ),
        body: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 16),
            alignment: Alignment.center,
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SAvatar(
                  size: 100,
                  url: userController.user?.avatar,
                  fallback: 'assets/images/default-avatar.png',
                  // action: SIconButton(
                  //   bgColor: Theme.of(context).scaffoldBackgroundColor,
                  //   paddingX: 4,
                  //   paddingY: 4,
                  //   size: 18,
                  //   child: SvgPicture.asset(
                  //     'assets/images/svg/camera.svg',
                  //     width: 20,
                  //     height: 20,
                  //     colorFilter: ColorFilter.mode(
                  //       Theme.of(context).colorScheme.onSurface,
                  //       BlendMode.srcIn,
                  //     ),
                  //   ),
                  // ),
                  // onTap: () {
                  //   showImagePicker(context: context);
                  // },
                ),
                SizedBox(height: 16),
                // OpacityTap(
                //   child: Text(tr("Change avatar"),
                //       style: TextStyle(
                //         fontWeight: FontWeight.w500,
                //       )),
                //   onTap: () {
                //     showImagePicker(context: context);
                //   },
                // ),
                MenuItem(
                  svgIcon: "assets/images/svg/user.svg",
                  title: tr("Name"),
                  subtitle: userController.user?.full_name ?? '',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FormScreen(
                          onSave: (values) async {
                            await userController.updateUser(
                              full_name: values['full_name'],
                            );

                            return true;
                          },
                          title: tr("Edit name"),
                          fields: [
                            FieldItem(
                              name: 'full_name',
                              label: tr("Name"),
                              rules: [RequiredRule()],
                              placeholder: tr("Enter name"),
                              defaultValue:
                                  userController.user?.full_name ?? '',
                              trailing: Opacity(
                                opacity: 0.5,
                                child: Text(
                                  tr("Name cannot contain special characters"),
                                ),
                              ),
                              maxLength: 30,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  isLink: true,
                ),
                // SizedBox(height: 16),
                MenuItem(
                  svgIcon: "assets/images/svg/identification.svg",
                  title: tr("Account ID"),
                  subtitle:
                      "https://spaceenglish.com/@${userController.user?.account_id}",
                  isLink: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FormScreen(
                          onSave: (values) async {
                            await userController.updateUser(
                              account_id: values['account_id'],
                            );

                            return true;
                          },
                          title: tr("Edit account ID"),
                          fields: [
                            FieldItem(
                              rules: [RequiredRule()],
                              name: 'account_id',
                              label: tr("Account ID"),
                              placeholder: tr("Enter account ID"),
                              defaultValue:
                                  userController.user?.account_id ?? '',
                              trailing: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  OpacityTap(
                                    onTap: () {
                                      Utils.showSnackBar(
                                        context: context,
                                        message: Text(
                                          tr("Account ID has been copied"),
                                        ),
                                        leading: Padding(
                                          padding: EdgeInsets.only(
                                            right: Spacing.small,
                                          ),
                                          child: SvgPicture.asset(
                                            'assets/images/svg/check-circle.svg',
                                            width: 20,
                                            height: 20,
                                            colorFilter: ColorFilter.mode(
                                              Constant.green,
                                              BlendMode.srcIn,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                    child: Text.rich(
                                      style: TextStyle(),
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'https://spaceenglish.com/',
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                          TextSpan(
                                            text: '@dangthuyenvuong ',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          WidgetSpan(
                                            child: SvgPicture.asset(
                                              'assets/images/svg/copy.svg',
                                              width: 16,
                                              height: 16,
                                              colorFilter: ColorFilter.mode(
                                                Theme.of(
                                                  context,
                                                ).colorScheme.onSurface,
                                                BlendMode.srcIn,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    tr(
                                      "Account ID can only include letters, numbers, underscores, and dots. When you change your Account ID, your profile link will also change.",
                                    ),
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    tr(
                                      "Each user can only change their Account ID 30 days",
                                    ),
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                              maxLength: 30,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                // MenuItem(
                //   svgIcon: "assets/images/svg/link.svg",
                //   title: "Liên kết tài khoản",
                //   subtitle: "Facebook, Google, Apple...",
                //   isLink: true,
                //   onTap: () {
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //         builder: (context) => _ConnectAccount(),
                //       ),
                //     );
                //   },
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ConnectAccount extends StatefulWidget {
  @override
  State<_ConnectAccount> createState() => _ConnectAccountState();
}

class _ConnectAccountState extends State<_ConnectAccount> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SAppBar(leading: SIconBack(), title: Text("Liên kết tài khoản")),
      body: Container(
        padding: EdgeInsets.symmetric(vertical: 32, horizontal: 16),
        child: Column(
          spacing: 8,
          children: [
            _ItemConnectAccount(
              icon: 'assets/images/svg/fb.svg',
              text: '${tr("Continue with")} Facebook',
            ),
            _ItemConnectAccount(
              icon: 'assets/images/svg/google.svg',
              text: '${tr("Continue with")} Google',
            ),
            _ItemConnectAccount(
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
      ),
    );
  }
}

class _ItemConnectAccount extends StatelessWidget {
  const _ItemConnectAccount({
    super.key,
    this.icon,
    required this.text,
    this.iconWidget,
  }) : assert(
         icon != null || iconWidget != null,
         'Either icon or iconWidget must be provided',
       );

  final String? icon;
  final String text;
  final Widget? iconWidget;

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
            // Get.offAll(() => MainScreen(),
            //     transition: Transition.rightToLeft,
            //     duration: Duration(milliseconds: 200));
          },
          child: Container(
            padding: EdgeInsets.all(12),
            child: Row(
              spacing: 8,
              children: [
                iconWidget ?? SvgPicture.asset(icon!, width: 24, height: 24),
                Expanded(
                  child: Text(
                    text,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Opacity(opacity: 0.5, child: Text("Đã kết nối")),
                Opacity(
                  opacity: 0.5,
                  child: SvgPicture.asset(
                    'assets/images/svg/chevron-right.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      Theme.of(context).colorScheme.onSurface,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
