import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ContainerWrap extends StatelessWidget {
  const ContainerWrap({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = const BorderRadius.all(Radius.circular(Spacing.xSmall)),
  });
  final Widget child;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Container(
      padding:
          padding ??
          EdgeInsets.symmetric(
            vertical: Spacing.small,
            horizontal: Spacing.mediumSmall,
          ),
      decoration: BoxDecoration(
        color: onSurface.withAlpha(10),
        borderRadius: borderRadius,
      ),
      child: child,
    );
  }
}

class InputNumber extends StatelessWidget {
  const InputNumber({super.key, this.controller, this.label, this.onChanged});

  final TextEditingController? controller;
  final String? label;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return ContainerWrap(
      padding: EdgeInsets.symmetric(),
      child: TextField(
        autocorrect: false,
        controller: controller,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12),
        scrollPadding: EdgeInsets.zero,
        keyboardType: TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*[,|.]?\d{0,5}')),
        ],
        decoration: InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.only(top: 4, bottom: 0),
          border: InputBorder.none,
          // labelText: "Take Profit",
          label: Center(
            child: Text(label ?? "", style: TextStyle(fontSize: 14)),
          ),
          labelStyle: TextStyle(fontSize: 12, color: onSurface.withAlpha(100)),
        ),
        onChanged: onChanged,
      ),
      // child: Row(
      //   children: [
      //     // Icon(
      //     //   CupertinoIcons.divide,
      //     //   size: 14,
      //     //   color: onSurface.withAlpha(100),
      //     // ),
      //     Expanded(
      //       child: Column(
      //         children: [
      //           Text(
      //             "Giá thị trường",
      //             textAlign: TextAlign.center,
      //             style: TextStyle(
      //               fontSize: 14,
      //               color: onSurface.withAlpha(100),
      //             ),
      //           ),
      //         ],
      //       ),
      //     ),
      //     // Icon(
      //     //   CupertinoIcons.add,
      //     //   size: 14,
      //     //   color: onSurface.withAlpha(100),
      //     // ),
      //   ],
      // ),
    );
  }
}
