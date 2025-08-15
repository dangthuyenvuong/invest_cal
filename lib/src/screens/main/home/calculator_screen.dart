import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:invest_cal/src/widgets/icon_back.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SAppBar(title: Text("Calculator"), leading: IconBack()),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Spacing.medium),
        child: Column(
          spacing: Spacing.small,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SButton(
              color: ButtonColor.grey,
              child: Text("Compound Interest Table"),
            ),
            SButton(
              color: ButtonColor.grey,
              child: Text("Liquidation Price"),
            ),
            SButton(
              color: ButtonColor.grey,
              child: Text("PNL"),
            ),
            SButton(
              color: ButtonColor.grey,
              child: Text("ROI"),
            ),
            SButton(
              color: ButtonColor.grey,
              child: Text("Margin Ratio"),
            ),
            SButton(
              color: ButtonColor.grey,
              child: Text("Entry Price"),
            ),
          ],
        ),
      ),
    );
  }
}