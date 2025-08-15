import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:invest_cal/src/models/feature/model.dart';
import 'package:invest_cal/src/screens/main/feature/feature.dart';

class IsolatedCrossBottomSheet extends StatelessWidget {
  const IsolatedCrossBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final controller = Get.find<FeatureController>();
    return Container(
      padding: EdgeInsets.all(Spacing.medium),
      child: Obx(() {
        final featureType = controller.featureSetting.featureType;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Margin Settings",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: Spacing.large),
            GestureDetector(
              onTap: () {
                controller.featureSetting = controller.featureSetting.copyWith(
                  featureType: FeatureType.cross,
                );
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: EdgeInsets.all(Spacing.medium),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: featureType == FeatureType.cross
                        ? onSurface
                        : onSurface.withAlpha(10),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(Spacing.medium),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Spacing.small,
                  children: [
                    Text(
                      "Cross",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Cross is a trading strategy that allows you to trade multiple cryptocurrencies at the same time. It is a type of trading strategy that allows you to trade multiple cryptocurrencies at the same time.",
                      style: TextStyle(
                        fontSize: 14,
                        color: onSurface.withAlpha(100),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: Spacing.large),
            GestureDetector(
              onTap: () {
                controller.featureSetting = controller.featureSetting.copyWith(
                  featureType: FeatureType.isolated,
                );
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: EdgeInsets.all(Spacing.medium),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: featureType == FeatureType.isolated
                        ? onSurface
                        : onSurface.withAlpha(10),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(Spacing.medium),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Spacing.small,
                  children: [
                    Text(
                      "Isolated",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Cross is a trading strategy that allows you to trade multiple cryptocurrencies at the same time. It is a type of trading strategy that allows you to trade multiple cryptocurrencies at the same time.",
                      style: TextStyle(
                        fontSize: 14,
                        color: onSurface.withAlpha(100),
                      ),
                    ),
                  ],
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
                    color: onSurface.withAlpha(100),
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(
                  child: Text(
                    "Chuyển chế độ margin chỉ áp dụng cho những hợp đồng được chọn.",
                    style: TextStyle(
                      height: 1.5,
                      fontSize: 14,
                      color: onSurface.withAlpha(100),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
