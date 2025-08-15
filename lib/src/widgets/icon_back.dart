import 'package:core/core.dart';
import 'package:flutter/material.dart';

class IconBack extends StatelessWidget {
  const IconBack({super.key, this.onTap, this.navigatorKey, this.icon});
  final VoidCallback? onTap;
  final GlobalKey<NavigatorState>? navigatorKey;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    // return GestureDetector(
    //   onTap: () {
    //     Navigator.pop(context);
    //   },
    //   child: SvgPicture.asset(
    //     'assets/images/svg/chevron-left.svg',
    //     width: 24,
    //     height: 24,
    //     colorFilter: ColorFilter.mode(
    //         Theme.of(context).colorScheme.onSurface, BlendMode.srcIn),
    //   ),
    // );
    return SIconButton(
      onTap: () {
        Navigator.pop(context);
        // if (navigatorKey != null) {
        //   navigatorKey!.currentState?.pop();
        // } else {
        //   Get.back();
        // }
      },
      child: Icon(icon ?? Icons.chevron_left, color: onSurface),
    );
  }
}
