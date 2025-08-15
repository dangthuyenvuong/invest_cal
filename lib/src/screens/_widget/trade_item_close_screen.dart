import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:invest_cal/src/controllers/trade.controller.dart';
import 'package:invest_cal/src/models/income_log/model.dart';
import 'package:invest_cal/src/models/trade/model.dart';
import 'package:invest_cal/src/screens/_widget/trade_item_widget.dart';
import 'package:invest_cal/src/screens/main/home/dca_calculator.dart';
import 'package:invest_cal/src/services/income_log.service.dart';
import 'package:invest_cal/src/utils/number.dart';

var _redColor = Color(0xFFf6455d);
var _greenColor = Color(0xFF2cbe85);

class TradeItemCloseScreen extends StatefulWidget {
  const TradeItemCloseScreen({
    super.key,
    required this.trade,
    this.scrollController,
    this.isClose = false,
  });
  final TradeCommand trade;
  final ScrollController? scrollController;
  final bool isClose;

  @override
  State<TradeItemCloseScreen> createState() => _TradeItemCloseScreenState();
}

class _TradeItemCloseScreenState extends State<TradeItemCloseScreen> {
  late final TextEditingController _exitPriceController;
  late final TextEditingController _pnlController;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _exitPriceController = TextEditingController(
      text: widget.trade.exitPrice.toString(),
    );
    _pnlController = TextEditingController(text: widget.trade.pnl.toString());
    _noteController = TextEditingController(text: widget.trade.note);
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final command = widget.trade.commands.first;
    final avgPrice = command.priceAvg;
    final size = command.size;
    final margin = command.margin;
    final liqPrice = command.liqPrice;
    final trade = widget.trade;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        trade.note = _noteController.text;
        trade.exitPrice = double.tryParse(_exitPriceController.text.replaceAll(',', '.')) ?? 0;
        trade.pnl = double.tryParse(_pnlController.text.replaceAll(',', '.')) ?? 0;
        trade.syncToLocal();
        if (trade.isClosed) {
          Get.find<TradeController>().closeTrade(trade);
        }
      },
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: Spacing.medium),
          child: Column(
            children: [
              Container(
                // decoration: BoxDecoration(
                //   border: Border(
                //     bottom: BorderSide(color: onSurface.withAlpha(30)),
                //   ),
                // ),
                padding: EdgeInsets.only(
                  left: Spacing.medium,
                  right: Spacing.small,
                  // bottom: Spacing.medium,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Spacing.small,
                  children: [
                    Row(
                      spacing: Spacing.xSmall,
                      children: [
                        if (widget.trade.type == TradeType.sell)
                          SellIcon()
                        else
                          BuyIcon(),
                        Text(
                          widget.trade.symbol,
                          style: TextStyle(
                            // fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: Spacing.xSmall,
                            vertical: Spacing.xSmall / 2,
                          ),
                          decoration: BoxDecoration(
                            color: onSurface.withAlpha(30),
                            borderRadius: BorderRadius.circular(Spacing.xSmall),
                          ),
                          child: Text(
                            "Cross ${command.leverage.toInt()}X",
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(),
                    Row(
                      spacing: Spacing.medium,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TradeField(
                            label: "Entry Price (USDT)",
                            isUnderline: true,
                            valueText: formatMoney(command.priceAvg).text,
                          ),
                        ),
                        Expanded(
                          child: TradeField(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            label: "Size (USDT)",
                            isUnderline: true,
                            valueText: formatMoney(size).text,
                          ),
                        ),

                        Expanded(
                          child: TradeField(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            label: "Margin (USDT)",
                            valueText: formatMoney(margin).text,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Spacing.medium),
                    Row(
                      spacing: Spacing.medium,
                      children: [
                        Expanded(
                          child: TradeInput(
                            label: "Exit Price (USDT)",
                            controller: _exitPriceController,
                            // onChanged: (value) {
                            //   setState(() {
                            //     _exitPriceController.text = value.toString();
                            //   });
                            // },
                          ),
                        ),
                        Expanded(
                          child: TradeInput(
                            signed: true,
                            label: "PNL (USDT)",
                            controller: _pnlController,
                            // onChanged: (value) {
                            //   setState(() {
                            //     _pnlController.text = value.toString();
                            //   });
                            // },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: Spacing.medium),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: Spacing.medium,
                    vertical: Spacing.medium,
                  ),
                  controller: widget.scrollController,
                  child: TextField(
                    controller: _noteController,
                    minLines: 1,
                    maxLines: 10,
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        // horizontal: 10,
                        vertical: Spacing.small,
                      ),
                      label: Text("Note"),
                      helper: Text(
                        "Add a note to reflect on this trade and improve your strategy.",
                        style: TextStyle(
                          fontSize: 12,
                          color: onSurface.withAlpha(100),
                        ),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 14,
                        color: onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: onSurface.withAlpha(30)),
                      ),
                    ),
                  ),
                ),
              ),
              if (widget.isClose)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: Spacing.medium,
                    vertical: Spacing.medium,
                  ),
                  child: SButton(
                    height: 40,
                    color: ButtonColor.red,
                    rounded: true,
                    child: Text("Close"),
                    onTap: () {
                      final exitPrice =
                          double.tryParse(_exitPriceController.text.replaceAll(',', '.')) ?? 0;
                      // final pnl =  double.tryParse(_pnlController.text.replaceAll(',', '.')) ?? 0;
                      if (exitPrice == 0) {
                        Modal.showSnackBar(
                          context: context,
                          icon: Icon(Icons.error, color: Colors.red),
                          message: Text('Please enter a valid exit price'),
                        );
                        return;
                      }
                      trade.isClosed = true;
                      trade.closingDate = DateTime.now();
                      // trade.exitPrice = exitPrice;
                      // trade.pnl = pnl;
                      Get.back();
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
