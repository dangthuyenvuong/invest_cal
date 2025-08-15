import 'package:core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:invest_cal/src/screens/main/home/dca_calculator.dart';
import 'package:invest_cal/src/screens/main/home/home.screen.dart';

class EditBalance extends StatefulWidget {
  const EditBalance({super.key, required this.balance});
  final double balance;

  @override
  State<EditBalance> createState() => _EditBalanceState();
}

class _EditBalanceState extends State<EditBalance> {
  final _balanceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _balanceController.text = Get.find<AccountController>().balance.toString();
  }

  @override
  Widget build(BuildContext context) {
    final bg = CupertinoColors.darkBackgroundGray;
    return GestureDetector(
      onTap: () {},
      child: IntrinsicHeight(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: Spacing.medium,
            vertical: Spacing.large,
          ),
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            spacing: Spacing.medium,
            children: [
              // Text("Số tiền"),
              TradeInput(
                label: "Balance (USDT)",
                controller: _balanceController,
                autofocus: true,
              ),
              Row(
                spacing: Spacing.small,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SButton(
                    color: ButtonColor.transparent,
                    child: Text("Cancel"),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  SButton(
                    minWidth: 100,
                    child: Text("Save"),
                    onTap: () {
                      Get.find<AccountController>().balance = double.parse(
                        _balanceController.text.replaceAll(',', '.'),
                      );
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
