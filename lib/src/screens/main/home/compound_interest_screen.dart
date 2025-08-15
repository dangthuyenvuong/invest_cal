import 'dart:math';

import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:invest_cal/src/constants/color.dart';
import 'package:invest_cal/src/controllers/storage.controller.dart';
import 'package:invest_cal/src/controllers/trade.controller.dart';
import 'package:invest_cal/src/utils/number.dart';
import 'package:invest_cal/src/widgets/icon_back.dart';

var todayStr = DateTime.now().toLocal().format("dd/MM/yyyy");
var today = DateTime.now().toLocal();

class CompoundInterestScreen extends StatefulWidget {
  const CompoundInterestScreen({super.key});

  @override
  State<CompoundInterestScreen> createState() => _CompoundInterestScreenState();
}

class _CompoundInterestScreenState extends State<CompoundInterestScreen> {
  final TextEditingController numOfDaysController = TextEditingController(
    text: "100",
  );
  final TextEditingController capitalController = TextEditingController(
    text: "300",
  );
  final TextEditingController interestController = CustomInputController(
    text: "1",
    suffixText: "%",
  );
  final TextEditingController startDateController = TextEditingController();
  final StorageController storageController = Get.find<StorageController>();
  final tradeController = Get.find<TradeController>();
  DateTime? startDate;
  Map<String, double> pnlByDate = {};

  // final FocusNode startDateFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    final model = storageController.compoundInterestModel;
    numOfDaysController.text = model.days.toString();
    capitalController.text = model.capital.toString();
    interestController.text = model.interest.toString();
    startDateController.text = model.startDate.format("dd/MM/yyyy");
    startDate = model.startDate;

    fetchPnlByDate();
  }

  void fetchPnlByDate() async {
    pnlByDate = {};
    setState(() {});
    final res = await tradeController.getPnlByDate(
      fromDate: startDate!,
      toDate: startDate!.add(
        Duration(days: int.tryParse(numOfDaysController.text) ?? 100),
      ),
    );
    pnlByDate = res.map((key, value) => MapEntry(key, value.pnl));
    setState(() {});
  }

  @override
  void dispose() {
    startDateController.dispose();
    // startDateFocusNode.dispose();
    numOfDaysController.dispose();
    capitalController.dispose();
    interestController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final numOfDays = int.tryParse(numOfDaysController.text) ?? 0;
    final money = double.tryParse(capitalController.text) ?? 0;
    final interrest =
        1 +
        (double.tryParse(interestController.text.replaceAll(",", ".")) ?? 0) /
            100;

    return Scaffold(
      appBar: SAppBar(
        title: Text("Compound Interest Calculator"),
        leading: IconBack(),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Spacing.medium,
              vertical: Spacing.small,
            ),
            child: Row(
              spacing: Spacing.xSmall,
              children: [
                Container(
                  width: 110,
                  child: TextField(
                    controller: numOfDaysController,
                    style: TextStyle(fontSize: 12),
                    scrollPadding: EdgeInsets.zero,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.only(top: 4, bottom: 0),
                      border: InputBorder.none,
                      // labelText: "Take Profit",
                      label: Text(
                        "Num of Days",
                        style: TextStyle(fontSize: 14),
                      ),
                      labelStyle: TextStyle(
                        // fontSize: 12,
                        color: onSurface.withAlpha(100),
                      ),
                    ),
                    onChanged: (value) {
                      storageController.compoundInterestModel =
                          storageController.compoundInterestModel.copyWith(
                            days: int.tryParse(value) ?? 0,
                          );
                      setState(() {});
                    },
                  ),
                ),
                Container(
                  width: 100,
                  child: TextField(
                    controller: capitalController,
                    style: TextStyle(fontSize: 12),
                    scrollPadding: EdgeInsets.zero,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*[,|.]?\d{0,2}'),
                      ),
                    ],
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.only(top: 4, bottom: 0),
                      border: InputBorder.none,
                      // labelText: "Take Profit",
                      label: Text(
                        "Starting Capital",
                        style: TextStyle(fontSize: 14),
                      ),
                      labelStyle: TextStyle(
                        // fontSize: 12,
                        color: onSurface.withAlpha(100),
                      ),
                    ),
                    onChanged: (value) {
                      storageController.compoundInterestModel =
                          storageController.compoundInterestModel.copyWith(
                            capital: double.tryParse(value) ?? 0,
                          );
                      setState(() {});
                    },
                  ),
                ),
                Container(
                  width: 100,
                  child: TextField(
                    controller: interestController,
                    style: TextStyle(fontSize: 12),
                    scrollPadding: EdgeInsets.zero,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*[,|.]?\d{0,5}'),
                      ),
                    ],
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.only(top: 4, bottom: 0),
                      border: InputBorder.none,
                      // labelText: "Take Profit",
                      label: Text(
                        "Daily Interest Rate",
                        style: TextStyle(fontSize: 14),
                      ),
                      labelStyle: TextStyle(
                        // fontSize: 12,
                        color: onSurface.withAlpha(100),
                      ),
                    ),
                    onChanged: (value) {
                      storageController.compoundInterestModel =
                          storageController.compoundInterestModel.copyWith(
                            interest: double.tryParse(value) ?? 0,
                          );
                      setState(() {});
                    },
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () async {
                      await Cupertino.showDatePicker(
                        context: context,
                        initialDateTime: startDate,
                        onDateTimeChanged: (date) {
                          startDateController.text = date.format("dd/MM/yyyy");
                          storageController.compoundInterestModel =
                              storageController.compoundInterestModel.copyWith(
                                startDate: date,
                              );
                          startDate = date;
                          setState(() {});
                        },
                      );
                    },
                    behavior: HitTestBehavior.opaque,
                    child: TextField(
                      enabled: false,
                      controller: startDateController,
                      // focusNode: startDateFocusNode,
                      // controller: interestController,
                      style: TextStyle(fontSize: 12, color: onSurface),
                      scrollPadding: EdgeInsets.zero,
                      keyboardType: TextInputType.datetime,
                      readOnly: true,

                      // inputFormatters: [
                      //   FilteringTextInputFormatter.allow(
                      //     RegExp(r'^\d*[,|.]?\d{0,2}'),
                      //   ),
                      // ],
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: EdgeInsets.only(top: 4, bottom: 0),
                        border: InputBorder.none,
                        // labelText: "Take Profit",
                        label: Text(
                          "Start Date",
                          style: TextStyle(fontSize: 14),
                        ),
                        labelStyle: TextStyle(
                          // fontSize: 12,
                          color: onSurface.withAlpha(100),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: Spacing.medium,
              vertical: Spacing.small,
            ),
            child: Row(
              spacing: Spacing.xSmall,
              children: [
                Container(
                  width: 110,
                  child: Text(
                    "Day",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: onSurface.withAlpha(100),
                    ),
                  ),
                ),
                Container(
                  width: 100,
                  child: Text(
                    "Balance",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: onSurface.withAlpha(100),
                    ),
                  ),
                ),
                Container(
                  width: 100,
                  child: Text(
                    "PnL",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: onSurface.withAlpha(100),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    // alignment: Alignment.centerRight,
                    child: Text(
                      "Realized PnL",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: onSurface.withAlpha(100),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              // shrinkWrap: true,
              // physics: NeverScrollableScrollPhysics(),
              itemCount: numOfDays,
              // itemExtent: 30,
              itemBuilder: (context, index) {
                final _money = money * (pow(interrest, index + 1));
                var bg = index % 2 == 0 ? onSurface.withAlpha(10) : null;
                final date = startDate!.add(Duration(days: index));
                final dateString = date.format("dd/MM/yyyy");

                if (todayStr == dateString) {
                  bg = Constants.green.withAlpha(50);
                }
                final estPnl = _money * (interrest - 1);
                final pnl = pnlByDate[dateString];
                final roi = pnl != null ? (pnl / _money) * 100 : 0;

                var _relPnl = pnl == null
                    ? "0"
                    : "${pnl > 0 ? "+" : ""}${formatMoney(pnl).text}";

                return Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(
                    horizontal: Spacing.medium,
                    // vertical: Spacing.small,
                  ),
                  decoration: BoxDecoration(color: bg),
                  child: Row(
                    spacing: Spacing.xSmall,
                    children: [
                      Container(
                        width: 110,
                        child: Text(
                          "${index + 1} - ${dateString}",
                          style: TextStyle(
                            fontSize: 12,
                            color: onSurface.withAlpha(100),
                          ),
                        ),
                      ),
                      Container(
                        width: 100,
                        child: Text(formatMoney(_money).text),
                      ),
                      Container(
                        width: 100,
                        child: Text(formatMoney(estPnl).text),
                      ),
                      if (date.isBefore(today.add(Duration(days: -1))) || pnl != null)
                      Expanded(
                        child: Text.rich(
                          textAlign: TextAlign.end,
                          TextSpan(
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: pnl == null
                                  ? onSurface.withAlpha(100)
                                  : pnl > 0
                                  ? Constants.green
                                  : Constants.red,
                            ),
                            children: [
                              TextSpan(
                                text: pnl == null
                                    ? "0"
                                    : "${pnl > 0 ? "+" : ""}${formatMoney(pnl).text}",
                              ),
                              if (pnl != null)
                                TextSpan(
                                  text: " ${roi.toStringAsFixed(2)}%",
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: onSurface.withAlpha(100),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
