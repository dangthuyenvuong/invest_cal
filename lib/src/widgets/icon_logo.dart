import 'package:flutter/material.dart';

class IconLogo extends StatelessWidget {
  const IconLogo({
    super.key,
    this.size = 24,
    this.padding,
  });
  final double size;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      child: Image.asset(
        'assets/images/logo.png',
        width: size,
        height: size,
      ),
    );
  }
}
