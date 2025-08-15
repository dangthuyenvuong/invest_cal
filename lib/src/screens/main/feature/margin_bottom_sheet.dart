import 'dart:math';

import 'package:core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:invest_cal/src/screens/_widget/container_wrap.dart';
import 'package:invest_cal/src/screens/main/feature/feature.dart';

var _margin = ["1X", "25X", "50X", "75X", "100X", "125X"];

class MarginBottomSheet extends StatefulWidget {
  const MarginBottomSheet({super.key, this.initialLeverage = 20});
  final int initialLeverage;

  @override
  State<MarginBottomSheet> createState() => _MarginBottomSheetState();
}

class _MarginBottomSheetState extends State<MarginBottomSheet> {
  final InputController _leverageController = InputController(suffixText: "X");
  int _leverage = 20;
  FocusNode _leverageFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _leverage = widget.initialLeverage;
    _leverageController.text = _leverage.toInt().toString();
    _leverageFocusNode.addListener(() {
      if (!_leverageFocusNode.hasFocus) {
        if (_leverageController.text.isEmpty) {
          _leverageController.text = "1";
        }
      }
    });
  }

  @override
  void dispose() {
    _leverageFocusNode.dispose();
    _leverageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return GestureDetector(
      onTap: () {
        _leverageFocusNode.unfocus();
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(Spacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Margin Settings",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: Spacing.large),
            ContainerWrap(
              padding: EdgeInsets.symmetric(
                vertical: Spacing.mediumSmall,
                horizontal: Spacing.small,
              ),
              borderRadius: BorderRadius.circular(Spacing.small),
              child: Row(
                spacing: Spacing.small,
                children: [
                  Icon(
                    CupertinoIcons.minus,
                    color: onSurface.withAlpha(100),
                    size: 14,
                  ),
                  Expanded(
                    child: TextField(
                      focusNode: _leverageFocusNode,
                      controller: _leverageController,
                      keyboardType: TextInputType.number,
                      style: TextStyle(fontSize: 14, color: onSurface),
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintStyle: TextStyle(fontSize: 14),
                      ),
                      onChanged: (value) {
                        setState(() {
                          try {
                            var val = int.parse(value);
                            if (val > 125) {
                              val = 125;
                              _leverageController.text = "125";
                            }
                            _leverage = val;
                          } catch (e) {
                            _leverage = 1;
                          }
                        });
                      },
                    ),
                  ),
                  Icon(
                    CupertinoIcons.plus,
                    color: onSurface.withAlpha(100),
                    size: 14,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: CupertinoSlider(
                // padding: EdgeInsets.only(
                //   top: 20,
                //   bottom: 10,
                //   left: 20,
                //   right: 20,
                // ),
                value: _leverage.toDouble(),
                onChanged: (value) {
                  setState(() {
                    _leverage = value.round();
              
                    if (_leverage % 5 != 0) {
                      HapticFeedback.selectionClick();
                    } else {
                      HapticFeedback.lightImpact();
                    }
              
                    _leverageController.text = _leverage.toString();
                  });
                },
                min: 1,
                max: 125,
                divisions: 125,
                activeColor: onSurface,
                // inactiveColor: onSurface.withAlpha(10),
                // divisions: 5,
                // secondaryTrackValue: 12,
                // divisions: 10,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 5, right: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  _margin.length,
                  (index) => Container(
                    padding: EdgeInsets.only(
                      right: index == _margin.length - 1 ? 5 : 0,
                    ),
                    child: Text(
                      _margin[index],
                      style: TextStyle(
                        fontSize: 12,
                        color: onSurface.withAlpha(100),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: Spacing.medium),
            Row(
              spacing: Spacing.small,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 4,
                  height: 4,
                  margin: EdgeInsets.only(top: 10),
                  decoration: BoxDecoration(
                    color: onSurface,
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(
                  child: Text(
                    "Việc chọn đòn bẩy cao hơn, chẳng hạn như[ 10x] sẽ làm tăng rủi ro thanh lý. Hãy luôn quản lý mức độ rủi ro của bạn. Xem bài viết trợ giúp của chúng tôi để biết thêm thông tin.",
                    style: TextStyle(
                      height: 1.5,
                      fontSize: 14,
                      color: onSurface,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: Spacing.medium),
            SizedBox(
              width: double.infinity,
              child: SButton(
                color: ButtonColor.yellow,
                height: 40,
                textColor: Colors.black,
                onTap: () {
                  final featureController = Get.find<FeatureController>();
                  featureController.featureSetting = featureController
                      .featureSetting
                      .copyWith(leverage: _leverage);
                  Navigator.pop(context);
                },
                child: Text("Confirm"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InputController extends TextEditingController {
  String? suffixText;
  final FocusNode? focusNode;

  InputController({super.text, this.suffixText, this.focusNode});

  bool get _hasFocus {
    return focusNode?.hasFocus ?? false;
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    return TextSpan(
      style: style,
      children: [
        TextSpan(text: value.text, style: style),
        if (suffixText != null) ...[
          // if (_hasFocus || value.text.isNotEmpty)
          TextSpan(text: '$suffixText', style: style),
        ],
      ],
    );
  }
}
